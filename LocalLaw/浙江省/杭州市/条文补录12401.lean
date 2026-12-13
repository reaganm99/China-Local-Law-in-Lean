import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第十一条（节选）　杭州市人民政府有关职能部门在度假区设立的分支机构，由度假区管委会与市政府有关职能部门实行双重领导，以度假区管委会为主。
明列经办方与办理记录
-/
def check_c878bac02b72_11 : Rule :=
  ⟨"杭州市人民政府有关职能部门在度假区设立的分支机构，", "度假区管委会与市政府有关职能部门", .listed, "实行双重领导，以度假区管委会为主"⟩
theorem rule_c878bac02b72_11 (e : Evidence) :
    recorded check_c878bac02b72_11 e = true ↔ e.inScope check_c878bac02b72_11.context = true ∧
      e.sameMatter = true ∧ required check_c878bac02b72_11 e :=
  recorded_iff check_c878bac02b72_11 e
example : tests check_c878bac02b72_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第五十条（节选）　工会工作人员在进行工资集体协商和签订、履行、变更、解除工资专项集体合同时违反本条例规定，损害职工或者工会权益的，由同级工会或者上级工会责令改正，并视情节予以处分。
备选经办方的同案记录
-/
def check_e54f0ca5cc62_50 : Rule :=
  ⟨"工会工作人员在进行工资集体协商和签订、履行、变更、解除工资专项集体合同时违反本条例规定，损害职工或者工会权益的，", "同级工会", .either "上级工会", "责令改正，并视情节予以处分"⟩
theorem rule_e54f0ca5cc62_50 (e : Evidence) :
    recorded check_e54f0ca5cc62_50 e = true ↔ e.inScope check_e54f0ca5cc62_50.context = true ∧
      e.sameMatter = true ∧ required check_e54f0ca5cc62_50 e :=
  recorded_iff check_e54f0ca5cc62_50 e
example : tests check_e54f0ca5cc62_50 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第十二条（节选）　农村集体经济组织成员大会的执行机构成员的薪酬，可以根据农村集体经济组织的规模和当年收益状况，结合岗位职责、工作实绩和当地村（居）民的收入水平，参考乡镇人民政府、街道办事处对本集体经济组织整体工作的年度考核结果，由成员大会或者成员代表大会讨论决定。
备选经办方的同案记录
-/
def check_e52333f8db5c_12 : Rule :=
  ⟨"农村集体经济组织成员大会的执行机构成员的薪酬，可以根据农村集体经济组织的规模和当年收益状况，结合岗位职责、工作实绩和当地村（居）民的收入水平，参考乡镇人民政府、街道办事处对本集体经济组织整体工作的年度考核结果，", "成员大会", .either "成员代表大会", "讨论决定"⟩
theorem rule_e52333f8db5c_12 (e : Evidence) :
    recorded check_e52333f8db5c_12 e = true ↔ e.inScope check_e52333f8db5c_12.context = true ∧
      e.sameMatter = true ∧ required check_e52333f8db5c_12 e :=
  recorded_iff check_e52333f8db5c_12 e
example : tests check_e52333f8db5c_12 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第九十条（节选）　农民集体所有土地上的住宅小区的物业管理可以参照本条例执行，由相关的村民委员会履行本条例规定的居民委员会职责。
明列经办方与办理记录
-/
def check_2b7f3803d975_90 : Rule :=
  ⟨"农民集体所有土地上的住宅小区的物业管理可以参照本条例执行，", "相关的村民委员会", .listed, "履行本条例规定的居民委员会职责"⟩
theorem rule_2b7f3803d975_90 (e : Evidence) :
    recorded check_2b7f3803d975_90 e = true ↔ e.inScope check_2b7f3803d975_90.context = true ∧
      e.sameMatter = true ∧ required check_2b7f3803d975_90 e :=
  recorded_iff check_2b7f3803d975_90 e
example : tests check_2b7f3803d975_90 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第五十九条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就行政管理等领域的特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用市的地方性法规设定的部分规定，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准后，由市人民代表大会常务委员会发布公告予以公布。
明列经办方与办理记录
-/
def check_5a09125f22fb_59 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以根据改革发展的需要，决定就行政管理等领域的特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用市的地方性法规设定的部分规定，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准后，", "市人民代表大会常务委员会", .listed, "发布公告予以公布"⟩
theorem rule_5a09125f22fb_59 (e : Evidence) :
    recorded check_5a09125f22fb_59 e = true ↔ e.inScope check_5a09125f22fb_59.context = true ∧
      e.sameMatter = true ∧ required check_5a09125f22fb_59 e :=
  recorded_iff check_5a09125f22fb_59 e
example : tests check_5a09125f22fb_59 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
