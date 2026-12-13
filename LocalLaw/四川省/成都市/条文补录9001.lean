import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第二十七条（节选）　（二）机场、车站、民用航空器、轨道交通、客运车辆等公共交通的经营管理者，采取播放音视频、发放宣传资料等方式宣传文明行为规范；
列明手段与对应事项核对
-/
def check_fb6b8ec3676f_27 : Rule :=
  ⟨"（二）机场、车站、民用航空器、轨道交通、客运车辆等公共交通的经营管理者，采取", ["播放音视频", "发放宣传资料"], "方式", "宣传文明行为规范"⟩
theorem rule_fb6b8ec3676f_27 (e : Evidence) :
    review check_fb6b8ec3676f_27 e = .listed ↔ matched check_fb6b8ec3676f_27 e :=
  listed_iff check_fb6b8ec3676f_27 e
example : tests check_fb6b8ec3676f_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第二十九条（节选）　市人民政府对确立的重点科学技术成果转化项目，通过政府采购、研究开发资助、发布产业技术指导目录、示范推广等方式予以支持。
列明手段与对应事项核对
-/
def check_dc9e860d555c_29 : Rule :=
  ⟨"市人民政府对确立的重点科学技术成果转化项目，通过", ["政府采购", "研究开发资助", "发布产业技术指导目录", "示范推广"], "方式", "予以支持"⟩
theorem rule_dc9e860d555c_29 (e : Evidence) :
    review check_dc9e860d555c_29 e = .listed ↔ matched check_dc9e860d555c_29 e :=
  listed_iff check_dc9e860d555c_29 e
example : tests check_dc9e860d555c_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
