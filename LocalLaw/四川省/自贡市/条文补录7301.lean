import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第三条（节选）　本条例所称户外广告设置，是指利用建（构）筑物、场地、设施、交通工具等载体设置灯箱、霓虹灯、电子显示装置、展示牌、实物造型或者其他形式向户外空间发布广告信息的行为。
定义的属类与限定语核对
-/
def check_fc82d0858a7d_3 : Rule :=
  ⟨"户外广告设置", "利用建（构）筑物、场地、设施、交通工具等载体设置灯箱、霓虹灯、电子显示装置、展示牌、实物造型或者其他形式向户外空间发布广告信息", "行为", []⟩
theorem rule_fc82d0858a7d_3 (e : Evidence) :
    review check_fc82d0858a7d_3 e = .matched ↔ fits check_fc82d0858a7d_3 e :=
  matched_iff check_fc82d0858a7d_3 e
example : tests check_fc82d0858a7d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第二条（节选）　本条例所称文明行为，是指遵守法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_268e43b731d9_2 : Rule :=
  ⟨"文明行为", "遵守法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_268e43b731d9_2 (e : Evidence) :
    review check_268e43b731d9_2 e = .matched ↔ fits check_268e43b731d9_2 e :=
  matched_iff check_268e43b731d9_2 e
example : tests check_268e43b731d9_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第二条（节选）　本条例所称物业管理，是指通过选聘物业服务人按照合同约定或者业主自行管理等方式，对物业服务区域内的建筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护物业服务区域内的环境卫生和相关秩序的活动。
定义的属类与限定语核对
-/
def check_7e556fc8ed1b_2 : Rule :=
  ⟨"物业管理", "通过选聘物业服务人按照合同约定或者业主自行管理等方式，对物业服务区域内的建筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护物业服务区域内的环境卫生和相关秩序", "活动", []⟩
theorem rule_7e556fc8ed1b_2 (e : Evidence) :
    review check_7e556fc8ed1b_2 e = .matched ↔ fits check_7e556fc8ed1b_2 e :=
  matched_iff check_7e556fc8ed1b_2 e
example : tests check_7e556fc8ed1b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
