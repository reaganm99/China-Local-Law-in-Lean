import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第六十一条（节选）　省人民代表大会选举产生的常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会的代表，通过的专门委员会组成人员，由主席团发布省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_0b5ffb63b6d9_61 : Rule :=
  ⟨"省人民代表大会选举产生的常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会的代表，通过的专门委员会组成人员，", "主席团", .listed, "发布省人民代表大会公告予以公布"⟩
theorem rule_0b5ffb63b6d9_61 (e : Evidence) :
    recorded check_0b5ffb63b6d9_61 e = true ↔ e.inScope check_0b5ffb63b6d9_61.context = true ∧
      e.sameMatter = true ∧ required check_0b5ffb63b6d9_61 e :=
  recorded_iff check_0b5ffb63b6d9_61 e
example : tests check_0b5ffb63b6d9_61 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第十三条（节选）　职工代表大会的代表由工人、技术人员、管理人员、企业领导人员和其他方面的职工组成。
明列经办方与办理记录
-/
def check_3d9a3046d31d_13 : Rule :=
  ⟨"职工代表大会的代表", "工人、技术人员、管理人员、企业", .listed, "领导人员和其他方面的职工组成"⟩
theorem rule_3d9a3046d31d_13 (e : Evidence) :
    recorded check_3d9a3046d31d_13 e = true ↔ e.inScope check_3d9a3046d31d_13.context = true ∧
      e.sameMatter = true ∧ required check_3d9a3046d31d_13 e :=
  recorded_iff check_3d9a3046d31d_13 e
example : tests check_3d9a3046d31d_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第十五条（节选）　《征用土地条例》实施以后至1987年1月1日《中华人民共和国土地管理法》（以下简称《土地管理法》）实施前，单位和个人使用国有土地，用于农、林、牧、渔业生产，且连续使用至申请确权时的土地，依法确定该使用者国有土地使用权，由使用者与有关部门依法签订书面合同。
明列经办方与办理记录
-/
def check_21ef2179a007_15 : Rule :=
  ⟨"《征用土地条例》实施以后至1987年1月1日《中华人民共和国土地管理法》（以下简称《土地管理法》）实施前，单位和个人使用国有土地，用于农、林、牧、渔业生产，且连续使用至申请确权时的土地，依法确定该使用者国有土地使用权，", "使用者与有关部门", .listed, "依法签订书面合同"⟩
theorem rule_21ef2179a007_15 (e : Evidence) :
    recorded check_21ef2179a007_15 e = true ↔ e.inScope check_21ef2179a007_15.context = true ∧
      e.sameMatter = true ∧ required check_21ef2179a007_15 e :=
  recorded_iff check_21ef2179a007_15 e
example : tests check_21ef2179a007_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第二十一条（节选）　燃气、自来水、电信、电力等单位应当在每年三月底前向市政设施行政主管部门申报当年的掘路计划，由市政设施行政主管部门统一安排挖掘工作。
明列经办方与办理记录
-/
def check_814bb514de71_21 : Rule :=
  ⟨"燃气、自来水、电信、电力等单位应当在每年三月底前向市政设施行政主管部门申报当年的掘路计划，", "市政设施行政主管部门", .listed, "统一安排挖掘工作"⟩
theorem rule_814bb514de71_21 (e : Evidence) :
    recorded check_814bb514de71_21 e = true ↔ e.inScope check_814bb514de71_21.context = true ∧
      e.sameMatter = true ∧ required check_814bb514de71_21 e :=
  recorded_iff check_814bb514de71_21 e
example : tests check_814bb514de71_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第三十八条（节选）　村民委员会成员有第一款、第二款所列行为之一的，由村民依照《海南省村民委员会选举办法》的规定罢免其职务。
明列经办方与办理记录
-/
def check_12f4262db827_38 : Rule :=
  ⟨"村民委员会成员有第一款、第二款所列行为之一的，", "村民", .listed, "依照《海南省村民委员会选举办法》的规定罢免其职务"⟩
theorem rule_12f4262db827_38 (e : Evidence) :
    recorded check_12f4262db827_38 e = true ↔ e.inScope check_12f4262db827_38.context = true ∧
      e.sameMatter = true ∧ required check_12f4262db827_38 e :=
  recorded_iff check_12f4262db827_38 e
example : tests check_12f4262db827_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第二十三条（节选）　学校在职教师以及其他工作人员违反本规定第十五条的，由教育行政部门责令改正并依法给予处分。
明列经办方与办理记录
-/
def check_07ca87ca45ce_23 : Rule :=
  ⟨"学校在职教师以及其他工作人员违反本规定第十五条的，", "教育行政部门", .listed, "责令改正并依法给予处分"⟩
theorem rule_07ca87ca45ce_23 (e : Evidence) :
    recorded check_07ca87ca45ce_23 e = true ↔ e.inScope check_07ca87ca45ce_23.context = true ∧
      e.sameMatter = true ∧ required check_07ca87ca45ce_23 e :=
  recorded_iff check_07ca87ca45ce_23 e
example : tests check_07ca87ca45ce_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
