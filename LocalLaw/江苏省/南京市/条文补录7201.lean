import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第六十六条（节选）　本市建立物业管理活动市、区、江北新区、街道办事处（镇人民政府）三级管理体系，
制度建设动作核对
-/
def check_0d36b2fd5de1_66 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "物业管理活动市、区、江北新区、街道办事处（镇人民政府）三级管理体系"⟩
theorem rule_0d36b2fd5de1_66 (e : Evidence) :
    review check_0d36b2fd5de1_66 e = .matched ↔ confirmed check_0d36b2fd5de1_66 e :=
  matched_iff check_0d36b2fd5de1_66 e
example : tests check_0d36b2fd5de1_66 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第五条（节选）　管理中心与其分支机构（分中心、管理部）应当实行统一的规章制度，
制度运行与推行核对
-/
def check_3bb4f3e4859a_5 : Rule :=
  ⟨"管理中心与其分支机构（分中心、管理部）", .duty, "", .operate, none, "统一的规章制度"⟩
theorem rule_3bb4f3e4859a_5 (e : Evidence) :
    review check_3bb4f3e4859a_5 e = .matched ↔ confirmed check_3bb4f3e4859a_5 e :=
  matched_iff check_3bb4f3e4859a_5 e
example : tests check_3bb4f3e4859a_5 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第三十条（节选）　公共客运经营者的经营条件实行年度审验制度，
制度运行与推行核对
-/
def check_ea838167428b_30 : Rule :=
  ⟨"公共客运经营者的经营条件", .stated, "", .operate, none, "年度审验制度"⟩
theorem rule_ea838167428b_30 (e : Evidence) :
    review check_ea838167428b_30 e = .matched ↔ confirmed check_ea838167428b_30 e :=
  matched_iff check_ea838167428b_30 e
example : tests check_ea838167428b_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第四十九条（节选）　本市建立养老服务顾问制度。
制度建设动作核对
-/
def check_bec7f38206cb_49 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "养老服务顾问制度"⟩
theorem rule_bec7f38206cb_49 (e : Evidence) :
    review check_bec7f38206cb_49 e = .matched ↔ confirmed check_bec7f38206cb_49 e :=
  matched_iff check_bec7f38206cb_49 e
example : tests check_bec7f38206cb_49 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第十七条（节选）　本市实行固体废物污染环境防治目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_121b064c85d5_17 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "固体废物污染环境防治目标责任制和考核评价制度"⟩
theorem rule_121b064c85d5_17 (e : Evidence) :
    review check_121b064c85d5_17 e = .matched ↔ confirmed check_121b064c85d5_17 e :=
  matched_iff check_121b064c85d5_17 e
example : tests check_121b064c85d5_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第二十五条（节选）　本市推行首席数据官制度，
制度运行与推行核对
-/
def check_b209d5eb9e30_25 : Rule :=
  ⟨"本市", .stated, "", .promote, none, "首席数据官制度"⟩
theorem rule_b209d5eb9e30_25 (e : Evidence) :
    review check_b209d5eb9e30_25 e = .matched ↔ confirmed check_b209d5eb9e30_25 e :=
  matched_iff check_b209d5eb9e30_25 e
example : tests check_b209d5eb9e30_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第五十一条（节选）　市生态环境主管部门会同气象等有关部门建立重污染天气监测预警和会商机制，
制度建设动作核对
-/
def check_7be9f2a3a457_51 : Rule :=
  ⟨"市生态环境主管部门会同气象等有关部门", .stated, "", .establish, none, "重污染天气监测预警和会商机制"⟩
theorem rule_7be9f2a3a457_51 (e : Evidence) :
    review check_7be9f2a3a457_51 e = .matched ↔ confirmed check_7be9f2a3a457_51 e :=
  matched_iff check_7be9f2a3a457_51 e
example : tests check_7be9f2a3a457_51 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第三十八条（节选）　本市建立健全新时代文明实践组织体系，
制度建立和完善分项核对
-/
def check_df0d94c62513_38 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "新时代文明实践组织体系"⟩
theorem rule_df0d94c62513_38 (e : Evidence) :
    review check_df0d94c62513_38 e = .matched ↔ confirmed check_df0d94c62513_38 e :=
  matched_iff check_df0d94c62513_38 e
example : tests check_df0d94c62513_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第十一条（节选）　市、区人民政府和江北新区管理机构建立健全残疾人统计调查制度，
制度建立和完善分项核对
-/
def check_b6dd69a2af10_11 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", .stated, "", .establish, (some .strengthen), "残疾人统计调查制度"⟩
theorem rule_b6dd69a2af10_11 (e : Evidence) :
    review check_b6dd69a2af10_11 e = .matched ↔ confirmed check_b6dd69a2af10_11 e :=
  matched_iff check_b6dd69a2af10_11 e
example : tests check_b6dd69a2af10_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第四条（节选）　流动人口服务管理实行居住登记和居住证制度。
制度运行与推行核对
-/
def check_7554387f4172_4 : Rule :=
  ⟨"流动人口服务管理", .stated, "", .operate, none, "居住登记和居住证制度"⟩
theorem rule_7554387f4172_4 (e : Evidence) :
    review check_7554387f4172_4 e = .matched ↔ confirmed check_7554387f4172_4 e :=
  matched_iff check_7554387f4172_4 e
example : tests check_7554387f4172_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第二十五条（节选）　市、区人民政府和江北新区管理机构建立以居住证为重要载体的流动人口公共服务保障体系，
制度建设动作核对
-/
def check_7554387f4172_25 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", .stated, "", .establish, none, "以居住证为重要载体的流动人口公共服务保障体系"⟩
theorem rule_7554387f4172_25 (e : Evidence) :
    review check_7554387f4172_25 e = .matched ↔ confirmed check_7554387f4172_25 e :=
  matched_iff check_7554387f4172_25 e
example : tests check_7554387f4172_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第二十条（节选）　公共信用信息的归集实行以统一社会信用代码为基础的目录清单制度。
制度运行与推行核对
-/
def check_515e0fb155dc_20 : Rule :=
  ⟨"公共信用信息的归集", .stated, "", .operate, none, "以统一社会信用代码为基础的目录清单制度"⟩
theorem rule_515e0fb155dc_20 (e : Evidence) :
    review check_515e0fb155dc_20 e = .matched ↔ confirmed check_515e0fb155dc_20 e :=
  matched_iff check_515e0fb155dc_20 e
example : tests check_515e0fb155dc_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第三条（节选）　本市建立科学技术进步的领导和工作机制，
制度建设动作核对
-/
def check_3287e27298cb_3 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "科学技术进步的领导和工作机制"⟩
theorem rule_3287e27298cb_3 (e : Evidence) :
    review check_3287e27298cb_3 e = .matched ↔ confirmed check_3287e27298cb_3 e :=
  matched_iff check_3287e27298cb_3 e
example : tests check_3287e27298cb_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第五十九条（节选）　本市建立产业引导母基金风险防范与容错机制，
制度建设动作核对
-/
def check_3287e27298cb_59 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "产业引导母基金风险防范与容错机制"⟩
theorem rule_3287e27298cb_59 (e : Evidence) :
    review check_3287e27298cb_59 e = .matched ↔ confirmed check_3287e27298cb_59 e :=
  matched_iff check_3287e27298cb_59 e
example : tests check_3287e27298cb_59 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第六条（节选）　市人民政府建立长江岸线保护联席会议制度，
制度建设动作核对
-/
def check_44474dc3f795_6 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "长江岸线保护联席会议制度"⟩
theorem rule_44474dc3f795_6 (e : Evidence) :
    review check_44474dc3f795_6 e = .matched ↔ confirmed check_44474dc3f795_6 e :=
  matched_iff check_44474dc3f795_6 e
example : tests check_44474dc3f795_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
