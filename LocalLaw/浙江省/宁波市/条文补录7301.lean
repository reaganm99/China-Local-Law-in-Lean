import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第四十四条（节选）　本条例所称企业代表组织，是指企业联合会、企业家协会、工商联、商会、行业协会等代表企业的组织。
定义的属类与限定语核对
-/
def check_724d51797d69_44 : Rule :=
  ⟨"企业代表组织", "企业联合会、企业家协会、工商联、商会、行业协会等代表企业", "组织", []⟩
theorem rule_724d51797d69_44 (e : Evidence) :
    review check_724d51797d69_44 e = .matched ↔ fits check_724d51797d69_44 e :=
  matched_iff check_724d51797d69_44 e
example : tests check_724d51797d69_44 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第三十九条（节选）　本条例所称前期物业管理，是指业主委员会与业主大会选聘的物业服务企业订立的物业服务合同生效前的物业管理活动。
定义的属类与限定语核对
-/
def check_b4d71d310d83_39 : Rule :=
  ⟨"前期物业管理", "业主委员会与业主大会选聘的物业服务企业订立的物业服务合同生效前", "物业管理活动", []⟩
theorem rule_b4d71d310d83_39 (e : Evidence) :
    review check_b4d71d310d83_39 e = .matched ↔ fits check_b4d71d310d83_39 e :=
  matched_iff check_b4d71d310d83_39 e
example : tests check_b4d71d310d83_39 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第二十八条（节选）　本条例所称户外广告设施设置，是指利用公共、自有或者他人所有的建筑物、构筑物、道路、广场以及公共交通工具等载体设立户外广告设施的行为。
定义的属类与限定语核对
-/
def check_df9634484fae_28 : Rule :=
  ⟨"户外广告设施设置", "利用公共、自有或者他人所有的建筑物、构筑物、道路、广场以及公共交通工具等载体设立户外广告设施", "行为", []⟩
theorem rule_df9634484fae_28 (e : Evidence) :
    review check_df9634484fae_28 e = .matched ↔ fits check_df9634484fae_28 e :=
  matched_iff check_df9634484fae_28 e
example : tests check_df9634484fae_28 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第二条（节选）　本条例所称的慈善活动，是指自然人、法人和非法人组织以捐赠财产或者提供服务等方式，自愿开展《中华人民共和国慈善法》第三条规定的公益活动。
定义的属类与限定语核对
-/
def check_f432637d663b_2 : Rule :=
  ⟨"慈善活动", "自然人、法人和非法人组织以捐赠财产或者提供服务等方式，自愿开展《中华人民共和国慈善法》第三条规定", "公益活动", []⟩
theorem rule_f432637d663b_2 (e : Evidence) :
    review check_f432637d663b_2 e = .matched ↔ fits check_f432637d663b_2 e :=
  matched_iff check_f432637d663b_2 e
example : tests check_f432637d663b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第三条（节选）　本条例所称的民办学校，是指国家机构以外的社会组织或者个人，利用非国家财政性经费举办的实施学前教育、中等及以下学历教育和其他文化教育、职业资格培训、职业技能培训的机构。
定义的属类与限定语核对
-/
def check_3ee3c60b51c1_3 : Rule :=
  ⟨"民办学校", "国家机构以外的社会组织或者个人，利用非国家财政性经费举办的实施学前教育、中等及以下学历教育和其他文化教育、职业资格培训、职业技能培训", "机构", []⟩
theorem rule_3ee3c60b51c1_3 (e : Evidence) :
    review check_3ee3c60b51c1_3 e = .matched ↔ fits check_3ee3c60b51c1_3 e :=
  matched_iff check_3ee3c60b51c1_3 e
example : tests check_3ee3c60b51c1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第三条（节选）　本条例所称菜市场，是指依法设立，由市场举办者提供固定商位（含场内摊位、店铺、营业房等，下同）和相应设施，提供物业服务，实施经营管理，有多个经营者进场独立从事果蔬、禽蛋、肉类、水产等各类食用农产品零售经营为主的交易场所。
定义的属类与限定语核对
-/
def check_e4bc445c2a98_3 : Rule :=
  ⟨"菜市场", "依法设立，由市场举办者提供固定商位（含场内摊位、店铺、营业房等，下同）和相应设施，提供物业服务，实施经营管理，有多个经营者进场独立从事果蔬、禽蛋、肉类、水产等各类食用农产品零售经营为主", "交易场所", []⟩
theorem rule_e4bc445c2a98_3 (e : Evidence) :
    review check_e4bc445c2a98_3 e = .matched ↔ fits check_e4bc445c2a98_3 e :=
  matched_iff check_e4bc445c2a98_3 e
example : tests check_e4bc445c2a98_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
