import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第三条（节选）　本条例所称中小学校是指国家、公民、法人和其他组织依法举办的全日制普通中学、小学、九年一贯制学校和教育行政部门直接管理的中等职业学校。
定义的属类与限定语核对
-/
def check_e1c557807f48_3 : Rule :=
  ⟨"中小学校", "国家、公民、法人和其他组织依法举办的全日制普通中学、小学、九年一贯制学校和教育行政部门直接管理", "中等职业学校", []⟩
theorem rule_e1c557807f48_3 (e : Evidence) :
    review check_e1c557807f48_3 e = .matched ↔ fits check_e1c557807f48_3 e :=
  matched_iff check_e1c557807f48_3 e
example : tests check_e1c557807f48_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第三条（节选）　本条例所称城市管理，是指对城市公共基础设施、公共客运交通、道路交通安全、市容环境卫生、环境保护、园林绿化等公共事务和秩序进行服务和管理的活动。
定义的属类与限定语核对
-/
def check_46977e581c83_3 : Rule :=
  ⟨"城市管理", "对城市公共基础设施、公共客运交通、道路交通安全、市容环境卫生、环境保护、园林绿化等公共事务和秩序进行服务和管理", "活动", []⟩
theorem rule_46977e581c83_3 (e : Evidence) :
    review check_46977e581c83_3 e = .matched ↔ fits check_46977e581c83_3 e :=
  matched_iff check_46977e581c83_3 e
example : tests check_46977e581c83_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第三条（节选）　本条例所称城市集中供热（以下称城市供热），是指利用热电联产、工业余热等热源，通过供热管网向城市热用户提供热水、蒸汽等生产和生活用热的行为。
定义的属类与限定语核对
-/
def check_3915041743a0_3 : Rule :=
  ⟨"城市集中供热（以下称城市供热）", "利用热电联产、工业余热等热源，通过供热管网向城市热用户提供热水、蒸汽等生产和生活用热", "行为", []⟩
theorem rule_3915041743a0_3 (e : Evidence) :
    review check_3915041743a0_3 e = .matched ↔ fits check_3915041743a0_3 e :=
  matched_iff check_3915041743a0_3 e
example : tests check_3915041743a0_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
