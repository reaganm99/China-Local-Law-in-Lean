import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第二十一条（节选）　除法律、法规另有规定外，行业协会商会不得代行公共管理职能，不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向市场主体收费或者变相收费。
另有规定例外核对
-/
def check_b0874dab98fa_21 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，行业协会商会不得代行公共管理职能，不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向市场主体收费或者变相收费", .law, [.regulation], false⟩
theorem rule_b0874dab98fa_21 (e : Evidence) :
    review check_b0874dab98fa_21 e = branch check_b0874dab98fa_21 ↔ matched check_b0874dab98fa_21 e :=
  branch_iff check_b0874dab98fa_21 e
example : tests check_b0874dab98fa_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第四十条（节选）　除法律、法规另有规定外，各部门对负责审批或者指导实施的行政许可事项，负责事中事后监管。
另有规定例外核对
-/
def check_b0874dab98fa_40 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，各部门对负责审批或者指导实施的行政许可事项，负责事中事后监管", .law, [.regulation], false⟩
theorem rule_b0874dab98fa_40 (e : Evidence) :
    review check_b0874dab98fa_40 e = branch check_b0874dab98fa_40 ↔ matched check_b0874dab98fa_40 e :=
  branch_iff check_b0874dab98fa_40 e
example : tests check_b0874dab98fa_40 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第五十条（节选）　确需采取普遍停产、停业措施的，应当履行报批手续，并合理确定实施范围和期限，提前书面通知市场主体或者向社会公告，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_b0874dab98fa_50 : Rule :=
  ⟨"确需采取普遍停产、停业措施的，应当履行报批手续，并合理确定实施范围和期限，提前书面通知市场主体或者向社会公告，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_b0874dab98fa_50 (e : Evidence) :
    review check_b0874dab98fa_50 e = branch check_b0874dab98fa_50 ↔ matched check_b0874dab98fa_50 e :=
  branch_iff check_b0874dab98fa_50 e
example : tests check_b0874dab98fa_50 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第七条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_10e746c3e530_7 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_10e746c3e530_7 (e : Evidence) :
    review check_10e746c3e530_7 e = branch check_10e746c3e530_7 ↔ matched check_10e746c3e530_7 e :=
  branch_iff check_10e746c3e530_7 e
example : tests check_10e746c3e530_7 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第四十四条（节选）　法律、行政法规另有规定的，从其规定。
另有规定援引核对
-/
def check_97e01ac587f5_44 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_97e01ac587f5_44 (e : Evidence) :
    review check_97e01ac587f5_44 e = branch check_97e01ac587f5_44 ↔ matched check_97e01ac587f5_44 e :=
  branch_iff check_97e01ac587f5_44 e
example : tests check_97e01ac587f5_44 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第六十四条（节选）　有关法律法规对行政处罚的决定机关另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_4a0c77326696_64 : Rule :=
  ⟨"", "有关法律法规对行政处罚的决定机关另有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_4a0c77326696_64 (e : Evidence) :
    review check_4a0c77326696_64 e = branch check_4a0c77326696_64 ↔ matched check_4a0c77326696_64 e :=
  branch_iff check_4a0c77326696_64 e
example : tests check_4a0c77326696_64 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第四条（节选）　法律、行政法规对产品质量的监督部门另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_21f017c20b8f_4 : Rule :=
  ⟨"", "法律、行政法规对产品质量的监督部门另有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_21f017c20b8f_4 (e : Evidence) :
    review check_21f017c20b8f_4 e = branch check_21f017c20b8f_4 ↔ matched check_21f017c20b8f_4 e :=
  branch_iff check_21f017c20b8f_4 e
example : tests check_21f017c20b8f_4 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第十五条（节选）　除法律另有规定外，不得阻碍另一方实施家庭教育。
另有规定例外核对
-/
def check_640598eb8fb8_15 : Rule :=
  ⟨"除", "法律另有规定", "外，不得阻碍另一方实施家庭教育", .law, [], false⟩
theorem rule_640598eb8fb8_15 (e : Evidence) :
    review check_640598eb8fb8_15 e = branch check_640598eb8fb8_15 ↔ matched check_640598eb8fb8_15 e :=
  branch_iff check_640598eb8fb8_15 e
example : tests check_640598eb8fb8_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第十条（节选）　法律、法规对设置户外广告的审批另有规定的从其规定。
另有规定援引核对
-/
def check_0466b24a3275_10 : Rule :=
  ⟨"", "法律、法规对设置户外广告的审批另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_0466b24a3275_10 (e : Evidence) :
    review check_0466b24a3275_10 e = branch check_0466b24a3275_10 ↔ matched check_0466b24a3275_10 e :=
  branch_iff check_0466b24a3275_10 e
example : tests check_0466b24a3275_10 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第十八条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_78c568db1442_18 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_78c568db1442_18 (e : Evidence) :
    review check_78c568db1442_18 e = branch check_78c568db1442_18 ↔ matched check_78c568db1442_18 e :=
  branch_iff check_78c568db1442_18 e
example : tests check_78c568db1442_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第三十一条（节选）　使用行政编制、参照行政机构进行管理的机关和组织的机构设置和编制管理，法律、法规有规定的，依照其规定执行；
另有规定援引核对
-/
def check_889904a46535_31 : Rule :=
  ⟨"使用行政编制、参照行政机构进行管理的机关和组织的机构设置和编制管理，", "法律、法规有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_889904a46535_31 (e : Evidence) :
    review check_889904a46535_31 e = branch check_889904a46535_31 ↔ matched check_889904a46535_31 e :=
  branch_iff check_889904a46535_31 e
example : tests check_889904a46535_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
