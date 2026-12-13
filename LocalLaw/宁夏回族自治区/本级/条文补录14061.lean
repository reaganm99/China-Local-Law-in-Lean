import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第四十七条（节选）　国有土地使用权出让、国有土地租赁等应当依照国家有关规定通过公开的交易平台进行交易，并纳入统一的公共资源交易平台体系。
义务中的两项关联记录
-/
def check_ff1f1d0a0ad6_47 : Rule :=
  ⟨"国有土地使用权出让、国有土地租赁等应当依照国家有关规定通过公开的交易平台进行交易，并纳入统一的公共资源交易平台体系。", .duty, "依照国家有关规定通过公开的交易平台进行交易", "纳入统一的公共资源交易平台体系"⟩
theorem rule_ff1f1d0a0ad6_47 (e : Evidence)
    (hs : e.scope check_ff1f1d0a0ad6_47.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_ff1f1d0a0ad6_47 e = .both ↔
      e.recorded check_ff1f1d0a0ad6_47.first = .yes ∧ e.recorded check_ff1f1d0a0ad6_47.second = .yes :=
  complete_iff check_ff1f1d0a0ad6_47 e hs hm
example : tests check_ff1f1d0a0ad6_47 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第十六条（节选）　县级以上人民政府水行政主管部门对水工程建设项目进行审查，应当自受理水工程建设单位申请之日起二十个工作日内提出意见，并将意见书面通知建设单位。
义务中的两项关联记录
-/
def check_0422c44dafe8_16 : Rule :=
  ⟨"县级以上人民政府水行政主管部门对水工程建设项目进行审查，应当自受理水工程建设单位申请之日起二十个工作日内提出意见，并将意见书面通知建设单位。", .duty, "自受理水工程建设单位申请之日起二十个工作日内提出意见", "将意见书面通知建设单位"⟩
theorem rule_0422c44dafe8_16 (e : Evidence)
    (hs : e.scope check_0422c44dafe8_16.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_0422c44dafe8_16 e = .both ↔
      e.recorded check_0422c44dafe8_16.first = .yes ∧ e.recorded check_0422c44dafe8_16.second = .yes :=
  complete_iff check_0422c44dafe8_16 e hs hm
example : tests check_0422c44dafe8_16 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第二十条（节选）　建筑工程的勘察、设计、施工以及建筑构配件生产、非标准设备加工，必须发包给具有相应资质等级并依法取得经营资格的承包方承包。
义务中的两项关联记录
-/
def check_270a545e5fe5_20 : Rule :=
  ⟨"建筑工程的勘察、设计、施工以及建筑构配件生产、非标准设备加工，必须发包给具有相应资质等级并依法取得经营资格的承包方承包。", .duty, "发包给具有相应资质等级", "依法取得经营资格的承包方承包"⟩
theorem rule_270a545e5fe5_20 (e : Evidence)
    (hs : e.scope check_270a545e5fe5_20.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_270a545e5fe5_20 e = .both ↔
      e.recorded check_270a545e5fe5_20.first = .yes ∧ e.recorded check_270a545e5fe5_20.second = .yes :=
  complete_iff check_270a545e5fe5_20 e hs hm
example : tests check_270a545e5fe5_20 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第二十五条（节选）　开采矿产资源，应当采取合理的开采顺序、开采方法，并采取有效措施确保矿产资源开采回采率、选矿回收率和综合利用率达到有关国家标准的要求。
义务中的两项关联记录
-/
def check_c3bf56cf6a9a_25 : Rule :=
  ⟨"开采矿产资源，应当采取合理的开采顺序、开采方法，并采取有效措施确保矿产资源开采回采率、选矿回收率和综合利用率达到有关国家标准的要求。", .duty, "采取合理的开采顺序、开采方法", "采取有效措施确保矿产资源开采回采率、选矿回收率和综合利用率达到有关国家标准的要求"⟩
theorem rule_c3bf56cf6a9a_25 (e : Evidence)
    (hs : e.scope check_c3bf56cf6a9a_25.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_c3bf56cf6a9a_25 e = .both ↔
      e.recorded check_c3bf56cf6a9a_25.first = .yes ∧ e.recorded check_c3bf56cf6a9a_25.second = .yes :=
  complete_iff check_c3bf56cf6a9a_25 e hs hm
example : tests check_c3bf56cf6a9a_25 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第二十三条（节选）　邮政管理部门审查快递业务经营许可申请，应当考虑国家安全等因素，并征求有关部门的意见。
义务中的两项关联记录
-/
def check_4014c059d9c5_23 : Rule :=
  ⟨"邮政管理部门审查快递业务经营许可申请，应当考虑国家安全等因素，并征求有关部门的意见。", .duty, "考虑国家安全等因素", "征求有关部门的意见"⟩
theorem rule_4014c059d9c5_23 (e : Evidence)
    (hs : e.scope check_4014c059d9c5_23.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_4014c059d9c5_23 e = .both ↔
      e.recorded check_4014c059d9c5_23.first = .yes ∧ e.recorded check_4014c059d9c5_23.second = .yes :=
  complete_iff check_4014c059d9c5_23 e hs hm
example : tests check_4014c059d9c5_23 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
