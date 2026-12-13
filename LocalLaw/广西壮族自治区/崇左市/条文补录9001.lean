import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第十九条（节选）　中小学校、幼儿园应当帮助农村留守儿童通过电话、视频等方式，加强与其父母的情感联系和亲情交流。
列明手段与对应事项核对
-/
def check_7e40c4a6a930_19 : Rule :=
  ⟨"中小学校、幼儿园应当帮助农村留守儿童通过", ["电话", "视频"], "方式", "加强与其父母的情感联系和亲情交流"⟩
theorem rule_7e40c4a6a930_19 (e : Evidence) :
    review check_7e40c4a6a930_19 e = .listed ↔ matched check_7e40c4a6a930_19 e :=
  listed_iff check_7e40c4a6a930_19 e
example : tests check_7e40c4a6a930_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第十条（节选）　鼓励任何组织和个人依法通过捐赠、资助、志愿服务等方式支持、参与白头叶猴栖息地的保护和管理活动。
列明手段与对应事项核对
-/
def check_719c4c6a3d9c_10 : Rule :=
  ⟨"鼓励任何组织和个人依法通过", ["捐赠", "资助", "志愿服务"], "方式", "支持、参与白头叶猴栖息地的保护和管理活动"⟩
theorem rule_719c4c6a3d9c_10 (e : Evidence) :
    review check_719c4c6a3d9c_10 e = .listed ↔ matched check_719c4c6a3d9c_10 e :=
  listed_iff check_719c4c6a3d9c_10 e
example : tests check_719c4c6a3d9c_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
