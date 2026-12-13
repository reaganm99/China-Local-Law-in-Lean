import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第三十五条（节选）　专门委员会办公会议由专门委员会主任委员、副主任委员和办事机构负责人组成。
明列经办方与办理记录
-/
def check_3f7a809d3a08_35 : Rule :=
  ⟨"专门委员会办公会议", "专门委员会主任委员、副主任委员和办事机构", .listed, "负责人组成"⟩
theorem rule_3f7a809d3a08_35 (e : Evidence) :
    recorded check_3f7a809d3a08_35 e = true ↔ e.inScope check_3f7a809d3a08_35.context = true ∧
      e.sameMatter = true ∧ required check_3f7a809d3a08_35 e :=
  recorded_iff check_3f7a809d3a08_35 e
example : tests check_3f7a809d3a08_35 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第二十五条（节选）　对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，由省人大常委会及时向全国人大常委会书面提出合宪性审查请求。
明列经办方与办理记录
-/
def check_cb0b626188a9_25 : Rule :=
  ⟨"对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，", "省人大常委会", .listed, "及时向全国人大常委会书面提出合宪性审查请求"⟩
theorem rule_cb0b626188a9_25 (e : Evidence) :
    recorded check_cb0b626188a9_25 e = true ↔ e.inScope check_cb0b626188a9_25.context = true ∧
      e.sameMatter = true ∧ required check_cb0b626188a9_25 e :=
  recorded_iff check_cb0b626188a9_25 e
example : tests check_cb0b626188a9_25 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第四十八条（节选）　有关专门委员会或者常务委员会工作机构对规范性文件审查后，认为不存在第四十七条规定情形之一的，由常务委员会负责备案审查的工作机构报常务委员会秘书长或者有关负责人同意后存档。
明列经办方与办理记录
-/
def check_8c311be551e7_48 : Rule :=
  ⟨"有关专门委员会或者常务委员会工作机构对规范性文件审查后，认为不存在第四十七条规定情形之一的，", "常务委员会", .listed, "负责备案审查的工作机构报常务委员会秘书长或者有关负责人同意后存档"⟩
theorem rule_8c311be551e7_48 (e : Evidence) :
    recorded check_8c311be551e7_48 e = true ↔ e.inScope check_8c311be551e7_48.context = true ∧
      e.sameMatter = true ∧ required check_8c311be551e7_48 e :=
  recorded_iff check_8c311be551e7_48 e
example : tests check_8c311be551e7_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第五条（节选）　矿山建设工程的设计（含开采方案，以下同）和施工，必须由依法取得设计、施工资格的单位承担。
明列经办方与办理记录
-/
def check_6661b50fcd3a_5 : Rule :=
  ⟨"矿山建设工程的设计（含开采方案，以下同）和施工，必须", "依法取得设计、施工资格的单位", .listed, "承担"⟩
theorem rule_6661b50fcd3a_5 (e : Evidence) :
    recorded check_6661b50fcd3a_5 e = true ↔ e.inScope check_6661b50fcd3a_5.context = true ∧
      e.sameMatter = true ∧ required check_6661b50fcd3a_5 e :=
  recorded_iff check_6661b50fcd3a_5 e
example : tests check_6661b50fcd3a_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第二十三条（节选）　各级教育行政部门和出版、发行部门要优先保证少数民族语言文字的教学用书，政策性亏损由省财政部门按照应当负担的比例划拨专项经费予以补贴。
明列经办方与办理记录
-/
def check_6fad89b6f5e2_23 : Rule :=
  ⟨"各级教育行政部门和出版、发行部门要优先保证少数民族语言文字的教学用书，政策性亏损", "省财政部门", .listed, "按照应当负担的比例划拨专项经费予以补贴"⟩
theorem rule_6fad89b6f5e2_23 (e : Evidence) :
    recorded check_6fad89b6f5e2_23 e = true ↔ e.inScope check_6fad89b6f5e2_23.context = true ∧
      e.sameMatter = true ∧ required check_6fad89b6f5e2_23 e :=
  recorded_iff check_6fad89b6f5e2_23 e
example : tests check_6fad89b6f5e2_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第二十三条（节选）　市（州）、县（市）人民政府地质矿产主管部门审批并颁发采矿许可证后，由市（州）地质矿产主管部门汇总，向省人民政府地质矿产主管部门备案。
明列经办方与办理记录
-/
def check_14d6367da2ce_23 : Rule :=
  ⟨"市（州）、县（市）人民政府地质矿产主管部门审批并颁发采矿许可证后，", "市（州）地质矿产主管部门", .listed, "汇总，向省人民政府地质矿产主管部门备案"⟩
theorem rule_14d6367da2ce_23 (e : Evidence) :
    recorded check_14d6367da2ce_23 e = true ↔ e.inScope check_14d6367da2ce_23.context = true ∧
      e.sameMatter = true ∧ required check_14d6367da2ce_23 e :=
  recorded_iff check_14d6367da2ce_23 e
example : tests check_14d6367da2ce_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第六十八条（节选）　违反本条例规定，骗取科学技术奖励的，由县级以上人民政府科学技术主管部门依法撤销奖励，追回奖章、证书和奖金等，并依法给予处分。
明列经办方与办理记录
-/
def check_513a1b55672b_68 : Rule :=
  ⟨"违反本条例规定，骗取科学技术奖励的，", "县级以上人民政府科学技术主管部门", .listed, "依法撤销奖励，追回奖章、证书和奖金等，并依法给予处分"⟩
theorem rule_513a1b55672b_68 (e : Evidence) :
    recorded check_513a1b55672b_68 e = true ↔ e.inScope check_513a1b55672b_68.context = true ∧
      e.sameMatter = true ∧ required check_513a1b55672b_68 e :=
  recorded_iff check_513a1b55672b_68 e
example : tests check_513a1b55672b_68 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第十四条（节选）　县级以上红十字会可以设名誉会长和名誉副会长，由本级红十字会理事会依照中国红十字会章程聘请。
明列经办方与办理记录
-/
def check_bdbe34b4f9a2_14 : Rule :=
  ⟨"县级以上红十字会可以设名誉会长和名誉副会长，", "本级红十字会理事会", .listed, "依照中国红十字会章程聘请"⟩
theorem rule_bdbe34b4f9a2_14 (e : Evidence) :
    recorded check_bdbe34b4f9a2_14 e = true ↔ e.inScope check_bdbe34b4f9a2_14.context = true ∧
      e.sameMatter = true ∧ required check_bdbe34b4f9a2_14 e :=
  recorded_iff check_bdbe34b4f9a2_14 e
example : tests check_bdbe34b4f9a2_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第二十二条（节选）　未承包出去作为公共放牧地的草原、未确认草原使用权的国家所有的草原，因滥牧等原因导致草原退化、沙化的，由县级以上人民政府采取禁牧等措施加强管理，实施草原修复治理，恢复植被。
明列经办方与办理记录
-/
def check_85509be71e2d_22 : Rule :=
  ⟨"未承包出去作为公共放牧地的草原、未确认草原使用权的国家所有的草原，因滥牧等原因导致草原退化、沙化的，", "县级以上人民政府", .listed, "采取禁牧等措施加强管理，实施草原修复治理，恢复植被"⟩
theorem rule_85509be71e2d_22 (e : Evidence) :
    recorded check_85509be71e2d_22 e = true ↔ e.inScope check_85509be71e2d_22.context = true ∧
      e.sameMatter = true ∧ required check_85509be71e2d_22 e :=
  recorded_iff check_85509be71e2d_22 e
example : tests check_85509be71e2d_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
