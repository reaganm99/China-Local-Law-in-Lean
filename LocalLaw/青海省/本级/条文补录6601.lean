import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第四十九条（节选）　省人民代表大会常务委员会组成人员、专门委员会组成人员的省人民代表大会代表职务被原选举单位罢免的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，由主席团或者省人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_b84ce2eb02a2_49 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会组成人员的省人民代表大会代表职务被原选举单位罢免的，其省人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，", "主席团", "省人民代表大会常务委员会", "予以公告"⟩
theorem rule_b84ce2eb02a2_49 (e : Evidence) :
    review check_b84ce2eb02a2_49 e = .found ↔ (e check_b84ce2eb02a2_49).applicable = .yes ∧
      (documented check_b84ce2eb02a2_49 e check_b84ce2eb02a2_49.first ∨ documented check_b84ce2eb02a2_49 e check_b84ce2eb02a2_49.second) :=
  found_iff check_b84ce2eb02a2_49 e
example : tests check_b84ce2eb02a2_49 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第四十二条（节选）　职工代表、职工董事、职工监事违背职工代表大会决议，失职渎职，损害职工民主权利的，由有关部门或者所在选举单位根据情节轻重，
机关承办候选逐项核对
-/
def check_33061315807e_42 : Rule :=
  ⟨"职工代表、职工董事、职工监事违背职工代表大会决议，失职渎职，损害职工民主权利的，", "有关部门", "所在选举单位", "根据情节轻重"⟩
theorem rule_33061315807e_42 (e : Evidence) :
    review check_33061315807e_42 e = .found ↔ (e check_33061315807e_42).applicable = .yes ∧
      (documented check_33061315807e_42 e check_33061315807e_42.first ∨ documented check_33061315807e_42 e check_33061315807e_42.second) :=
  found_iff check_33061315807e_42 e
example : tests check_33061315807e_42 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第五十四条（节选）　当选代表名单由选举委员会或者人民代表大会主席团予以公布。
机关承办候选逐项核对
-/
def check_3f133be2ef77_54 : Rule :=
  ⟨"当选代表名单", "选举委员会", "人民代表大会主席团", "予以公布"⟩
theorem rule_3f133be2ef77_54 (e : Evidence) :
    review check_3f133be2ef77_54 e = .found ↔ (e check_3f133be2ef77_54).applicable = .yes ∧
      (documented check_3f133be2ef77_54 e check_3f133be2ef77_54.first ∨ documented check_3f133be2ef77_54 e check_3f133be2ef77_54.second) :=
  found_iff check_3f133be2ef77_54 e
example : tests check_3f133be2ef77_54 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第二十二条（节选）　不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村牧区土地，由村集体经济组织或者村（牧）民委员会通过招标、拍卖、公开协商等方式（以下简称其他方式）发包。
机关承办候选逐项核对
-/
def check_3f743455ffc4_22 : Rule :=
  ⟨"不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村牧区土地，", "村集体经济组织", "村（牧）民委员会", "通过招标、拍卖、公开协商等方式（以下简称其他方式）发包"⟩
theorem rule_3f743455ffc4_22 (e : Evidence) :
    review check_3f743455ffc4_22 e = .found ↔ (e check_3f743455ffc4_22).applicable = .yes ∧
      (documented check_3f743455ffc4_22 e check_3f743455ffc4_22.first ∨ documented check_3f743455ffc4_22 e check_3f743455ffc4_22.second) :=
  found_iff check_3f743455ffc4_22 e
example : tests check_3f743455ffc4_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第二十九条（节选）　常务委员会执法检查工作由本级人民代表大会有关专门委员会或者常务委员会有关工作机构具体组织实施。
机关承办候选逐项核对
-/
def check_29cdf146ee94_29 : Rule :=
  ⟨"常务委员会执法检查工作", "本级人民代表大会有关专门委员会", "常务委员会有关工作机构具体组织", "实施"⟩
theorem rule_29cdf146ee94_29 (e : Evidence) :
    review check_29cdf146ee94_29 e = .found ↔ (e check_29cdf146ee94_29).applicable = .yes ∧
      (documented check_29cdf146ee94_29 e check_29cdf146ee94_29.first ∨ documented check_29cdf146ee94_29 e check_29cdf146ee94_29.second) :=
  found_iff check_29cdf146ee94_29 e
example : tests check_29cdf146ee94_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第五十条（节选）　重点用能单位未依法设立能源管理岗位的，由省节能主管部门或者省节能监察机构责令改正；
机关承办候选逐项核对
-/
def check_c7cf16e358ea_50 : Rule :=
  ⟨"重点用能单位未依法设立能源管理岗位的，", "省节能主管部门", "省节能监察机构", "责令改正"⟩
theorem rule_c7cf16e358ea_50 (e : Evidence) :
    review check_c7cf16e358ea_50 e = .found ↔ (e check_c7cf16e358ea_50).applicable = .yes ∧
      (documented check_c7cf16e358ea_50 e check_c7cf16e358ea_50.first ∨ documented check_c7cf16e358ea_50 e check_c7cf16e358ea_50.second) :=
  found_iff check_c7cf16e358ea_50 e
example : tests check_c7cf16e358ea_50 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第二条（节选）　具体组成人数由村民会议或者村民代表会议讨论确定。
会议承办候选逐项核对
-/
def check_a93a589f7836_2 : Rule :=
  ⟨"具体组成人数", "村民会议", "村民代表会议", "讨论确定"⟩
theorem rule_a93a589f7836_2 (e : Evidence) :
    review check_a93a589f7836_2 e = .found ↔ (e check_a93a589f7836_2).applicable = .yes ∧
      (documented check_a93a589f7836_2 e check_a93a589f7836_2.first ∨ documented check_a93a589f7836_2 e check_a93a589f7836_2.second) :=
  found_iff check_a93a589f7836_2 e
example : tests check_a93a589f7836_2 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
