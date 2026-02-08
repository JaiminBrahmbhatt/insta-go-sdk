package instagram

import (
	"testing"
)

func TestValidateLocationID(t *testing.T) {
	tests := []struct {
		name      string
		locationID string
		wantError bool
	}{
		{"Empty is valid", "", false},
		{"Valid numeric ID", "105646049475744", false},
		{"Valid short ID", "123", false},
		{"Valid long ID", "123456789012345678901234", false},
		{"Invalid: letters", "abc123", true},
		{"Invalid: space", "105646 049475744", true},
		{"Invalid: hyphen", "105646049475744-1", true},
		{"Invalid: special chars", "105646049475744!", true},
		{"Invalid: decimal", "105646049475744.0", true},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			err := validateLocationID(tt.locationID)
			if (err != nil) != tt.wantError {
				t.Errorf("validateLocationID(%q) error = %v, wantError %v", tt.locationID, err, tt.wantError)
			}
		})
	}
}

func TestPost_LocationIDField(t *testing.T) {
	// Ensure Post struct has LocationID and it is used (compile-time and doc check)
	p := Post{
		ImageURL:   "https://example.com/img.jpg",
		Caption:    "Test",
		Type:       MediaTypeImage,
		LocationID: "105646049475744",
	}
	if p.LocationID != "105646049475744" {
		t.Errorf("Post.LocationID = %q, want 105646049475744", p.LocationID)
	}
}

func TestCarouselPost_LocationIDField(t *testing.T) {
	// Ensure CarouselPost struct has LocationID
	c := CarouselPost{
		Items: []Post{
			{ImageURL: "https://example.com/a.jpg", Type: MediaTypeImage},
			{ImageURL: "https://example.com/b.jpg", Type: MediaTypeImage},
		},
		Caption:    "Carousel",
		LocationID: "105646049475744",
	}
	if c.LocationID != "105646049475744" {
		t.Errorf("CarouselPost.LocationID = %q, want 105646049475744", c.LocationID)
	}
}
