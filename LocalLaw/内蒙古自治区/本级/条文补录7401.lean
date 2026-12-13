import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第十七条（节选）　盟、设区的市级以上人才工作综合主管部门按照人才强区和创新驱动发展战略的要求，持续深化、优化整合人才工程、计划、项目，
明列依据与办理记录核对
-/
def check_1ae0a7d47f2d_17 : Rule :=
  ⟨"盟、设区的市级以上人才工作综合主管部门", .record, .requirement, "按照人才强区和创新驱动发展战略的要求", "持续深化、优化整合人才工程、计划、项目"⟩
theorem rule_1ae0a7d47f2d_17 (e : Evidence) :
    review check_1ae0a7d47f2d_17 e = .matched ↔ confirmed check_1ae0a7d47f2d_17 e :=
  matched_iff check_1ae0a7d47f2d_17 e
example : tests check_1ae0a7d47f2d_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第二十三条（节选）　有关专门委员会的组成人员，根据需要，列席常务委员会会议。
实际情况和需要核对
-/
def check_3f6593e7d9cb_23 : Rule :=
  ⟨"有关专门委员会的组成人员，", .record, .need, "根据需要", "列席常务委员会会议"⟩
theorem rule_3f6593e7d9cb_23 (e : Evidence) :
    review check_3f6593e7d9cb_23 e = .matched ↔ confirmed check_3f6593e7d9cb_23 e :=
  matched_iff check_3f6593e7d9cb_23 e
example : tests check_3f6593e7d9cb_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第二十一条（节选）　大会秘书处根据工作需要，设立若干办事机构。
实际情况和需要核对
-/
def check_f3c0ede61e6b_21 : Rule :=
  ⟨"大会秘书处", .record, .need, "根据工作需要", "设立若干办事机构"⟩
theorem rule_f3c0ede61e6b_21 (e : Evidence) :
    review check_f3c0ede61e6b_21 e = .matched ↔ confirmed check_f3c0ede61e6b_21 e :=
  matched_iff check_f3c0ede61e6b_21 e
example : tests check_f3c0ede61e6b_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第三十八条（节选）　国家出资企业的企业改制、关联交易、资产评估、国有资产转让等重大事项，依照《中华人民共和国企业国有资产法》等法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_f2e590ff8ada_38 : Rule :=
  ⟨"国家出资企业的企业改制、关联交易、资产评估、国有资产转让等重大事项，", .record, .rule, "依照《中华人民共和国企业国有资产法》等法律、法规的规定", "执行"⟩
theorem rule_f2e590ff8ada_38 (e : Evidence) :
    review check_f2e590ff8ada_38 e = .matched ↔ confirmed check_f2e590ff8ada_38 e :=
  matched_iff check_f2e590ff8ada_38 e
example : tests check_f2e590ff8ada_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第十三条（节选）　(二)审查用人单位按照要求报送的书面材料；
明列依据与办理记录核对
-/
def check_84d842b52e57_13 : Rule :=
  ⟨"(二)审查用人单位", .record, .requirement, "按照要求", "报送的书面材料"⟩
theorem rule_84d842b52e57_13 (e : Evidence) :
    review check_84d842b52e57_13 e = .matched ↔ confirmed check_84d842b52e57_13 e :=
  matched_iff check_84d842b52e57_13 e
example : tests check_84d842b52e57_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第五十二条（节选）　罢免各级人民代表大会代表的具体办法和程序，依照选举法第五十条、第五十一条、第五十二条、第五十三条和第五十四条的规定办理。
明列依据与办理记录核对
-/
def check_7af522fa468a_52 : Rule :=
  ⟨"罢免各级人民代表大会代表的具体办法和程序，", .record, .rule, "依照选举法第五十条、第五十一条、第五十二条、第五十三条和第五十四条的规定", "办理"⟩
theorem rule_7af522fa468a_52 (e : Evidence) :
    review check_7af522fa468a_52 e = .matched ↔ confirmed check_7af522fa468a_52 e :=
  matched_iff check_7af522fa468a_52 e
example : tests check_7af522fa468a_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第六十七条（节选）　自治区与香港特别行政区、澳门特别行政区和台湾地区进行宗教交往，按照法律、行政法规和国家有关规定办理。
明列依据与办理记录核对
-/
def check_2e018201071f_67 : Rule :=
  ⟨"自治区与香港特别行政区、澳门特别行政区和台湾地区进行宗教交往，", .record, .rule, "按照法律、行政法规和国家有关规定", "办理"⟩
theorem rule_2e018201071f_67 (e : Evidence) :
    review check_2e018201071f_67 e = .matched ↔ confirmed check_2e018201071f_67 e :=
  matched_iff check_2e018201071f_67 e
example : tests check_2e018201071f_67 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第五十九条（节选）　旗县级以上人民政府发展改革、财政、农牧、审计等部门按照各自职责对农牧业农村牧区投入优先保障机制落实情况、乡村振兴资金使用情况和绩效等实施监督检查，
明列依据与办理记录核对
-/
def check_fdeaff023468_59 : Rule :=
  ⟨"旗县级以上人民政府发展改革、财政、农牧、审计等部门", .record, .division, "按照各自职责", "对农牧业农村牧区投入优先保障机制落实情况、乡村振兴资金使用情况和绩效等实施监督检查"⟩
theorem rule_fdeaff023468_59 (e : Evidence) :
    review check_fdeaff023468_59 e = .matched ↔ confirmed check_fdeaff023468_59 e :=
  matched_iff check_fdeaff023468_59 e
example : tests check_fdeaff023468_59 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第四十四条（节选）　农村牧区土地承包经营纠纷调解仲裁按照国家有关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_b4e427d19eb2_44 : Rule :=
  ⟨"农村牧区土地承包经营纠纷调解仲裁", .record, .rule, "按照国家有关法律、法规的规定", "执行"⟩
theorem rule_b4e427d19eb2_44 (e : Evidence) :
    review check_b4e427d19eb2_44 e = .matched ↔ confirmed check_b4e427d19eb2_44 e :=
  matched_iff check_b4e427d19eb2_44 e
example : tests check_b4e427d19eb2_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第三十六条（节选）　企业、事业单位、社会组织依照法律、法规和有关规定实行厂务、事务公开制度，
明列依据与办理记录核对
-/
def check_f543a1a9dfc6_36 : Rule :=
  ⟨"企业、事业单位、社会组织", .record, .rule, "依照法律、法规和有关规定", "实行厂务、事务公开制度"⟩
theorem rule_f543a1a9dfc6_36 (e : Evidence) :
    review check_f543a1a9dfc6_36 e = .matched ↔ confirmed check_f543a1a9dfc6_36 e :=
  matched_iff check_f543a1a9dfc6_36 e
example : tests check_f543a1a9dfc6_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第十三条（节选）　归侨学生、归侨子女和华侨子女在自治区内报考非义务教育的学校，按照招生的有关规定给予照顾。
明列依据与办理记录核对
-/
def check_a6b2de6fe3bb_13 : Rule :=
  ⟨"归侨学生、归侨子女和华侨子女在自治区内报考非义务教育的学校，", .record, .rule, "按照招生的有关规定", "给予照顾"⟩
theorem rule_a6b2de6fe3bb_13 (e : Evidence) :
    review check_a6b2de6fe3bb_13 e = .matched ↔ confirmed check_a6b2de6fe3bb_13 e :=
  matched_iff check_a6b2de6fe3bb_13 e
example : tests check_a6b2de6fe3bb_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第十五条（节选）　以盟市为统筹单位，按照覆盖人口每人每年不少于一元的标准落实投入经费，
明列依据与办理记录核对
-/
def check_19b0aed66228_15 : Rule :=
  ⟨"以盟市为统筹单位，", .record, .standard, "按照覆盖人口每人每年不少于一元的标准", "落实投入经费"⟩
theorem rule_19b0aed66228_15 (e : Evidence) :
    review check_19b0aed66228_15 e = .matched ↔ confirmed check_19b0aed66228_15 e :=
  matched_iff check_19b0aed66228_15 e
example : tests check_19b0aed66228_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第五十三条（节选）　自治区人民政府管理节能工作的部门和行业管理部门按照各自职责对享受财政补贴、税收优惠和专项资金支持项目的节能情况进行定期监督检查，
明列依据与办理记录核对
-/
def check_bba3928a378a_53 : Rule :=
  ⟨"自治区人民政府管理节能工作的部门和行业管理部门", .record, .division, "按照各自职责", "对享受财政补贴、税收优惠和专项资金支持项目的节能情况进行定期监督检查"⟩
theorem rule_bba3928a378a_53 (e : Evidence) :
    review check_bba3928a378a_53 e = .matched ↔ confirmed check_bba3928a378a_53 e :=
  matched_iff check_bba3928a378a_53 e
example : tests check_bba3928a378a_53 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第二条（节选）　在自治区行政区域内，公民、法人或者其他组织依照《中华人民共和国行政复议法》的规定向行政复议机关提出行政复议申请，
明列依据与办理记录核对
-/
def check_87f5d04844de_2 : Rule :=
  ⟨"在自治区行政区域内，公民、法人或者其他组织", .record, .rule, "依照《中华人民共和国行政复议法》的规定", "向行政复议机关提出行政复议申请"⟩
theorem rule_87f5d04844de_2 (e : Evidence) :
    review check_87f5d04844de_2 e = .matched ↔ confirmed check_87f5d04844de_2 e :=
  matched_iff check_87f5d04844de_2 e
example : tests check_87f5d04844de_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第五十五条（节选）　高等学校依据国家的有关规定，以经济社会发展和学生职业生涯发展需求为导向，
明列依据与办理记录核对
-/
def check_b3f9693070ff_55 : Rule :=
  ⟨"高等学校", .record, .rule, "依据国家的有关规定", "以经济社会发展和学生职业生涯发展需求为导向"⟩
theorem rule_b3f9693070ff_55 (e : Evidence) :
    review check_b3f9693070ff_55 e = .matched ↔ confirmed check_b3f9693070ff_55 e :=
  matched_iff check_b3f9693070ff_55 e
example : tests check_b3f9693070ff_55 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第三十二条（节选）　旗县级以上负责机关事务管理的机构按照职责分工开展本级机关公务接待工作，
明列依据与办理记录核对
-/
def check_aee5d3896f66_32 : Rule :=
  ⟨"旗县级以上负责机关事务管理的机构", .record, .division, "按照职责分工", "开展本级机关公务接待工作"⟩
theorem rule_aee5d3896f66_32 (e : Evidence) :
    review check_aee5d3896f66_32 e = .matched ↔ confirmed check_aee5d3896f66_32 e :=
  matched_iff check_aee5d3896f66_32 e
example : tests check_aee5d3896f66_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第十四条（节选）　档案馆可以根据需要，配备兼通国家通用语言文字和少数民族语言文字的档案工作人员，
明列依据与可选行为核对
-/
def check_83290b3f8b79_14 : Rule :=
  ⟨"档案馆", .option, .need, "根据需要", "配备兼通国家通用语言文字和少数民族语言文字的档案工作人员"⟩
theorem rule_83290b3f8b79_14 (e : Evidence) :
    review check_83290b3f8b79_14 e = .matched ↔ confirmed check_83290b3f8b79_14 e :=
  matched_iff check_83290b3f8b79_14 e
example : tests check_83290b3f8b79_14 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第十三条（节选）　自治区人民政府住房和城乡建设行政主管部门根据国家民用建筑节能、绿色建筑相关标准，制定自治区民用建筑节能标准，
明列依据与办理记录核对
-/
def check_10b765ff0dd5_13 : Rule :=
  ⟨"自治区人民政府住房和城乡建设行政主管部门", .record, .standard, "根据国家民用建筑节能、绿色建筑相关标准", "制定自治区民用建筑节能标准"⟩
theorem rule_10b765ff0dd5_13 (e : Evidence) :
    review check_10b765ff0dd5_13 e = .matched ↔ confirmed check_10b765ff0dd5_13 e :=
  matched_iff check_10b765ff0dd5_13 e
example : tests check_10b765ff0dd5_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第四十九条（节选）　按照绿色建筑标准建设的商品房，
明列依据与办理记录核对
-/
def check_10b765ff0dd5_49 : Rule :=
  ⟨"", .record, .standard, "按照绿色建筑标准", "建设的商品房"⟩
theorem rule_10b765ff0dd5_49 (e : Evidence) :
    review check_10b765ff0dd5_49 e = .matched ↔ confirmed check_10b765ff0dd5_49 e :=
  matched_iff check_10b765ff0dd5_49 e
example : tests check_10b765ff0dd5_49 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第十四条（节选）　电力主管部门专用通信线、通信电缆线路设施及其辅助设施和微波塔、微波站、通信卫星地面站设施的保护，依照国家有关法规和国务院、中央军委关于保护通信线路的规定执行。
明列依据与办理记录核对
-/
def check_cf1ce8b61574_14 : Rule :=
  ⟨"电力主管部门专用通信线、通信电缆线路设施及其辅助设施和微波塔、微波站、通信卫星地面站设施的保护，", .record, .rule, "依照国家有关法规和国务院、中央军委关于保护通信线路的规定", "执行"⟩
theorem rule_cf1ce8b61574_14 (e : Evidence) :
    review check_cf1ce8b61574_14 e = .matched ↔ confirmed check_cf1ce8b61574_14 e :=
  matched_iff check_cf1ce8b61574_14 e
example : tests check_cf1ce8b61574_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第三十八条（节选）　各部门、各单位应当按照有关规定向社会公开以下预算绩效管理相关信息，
明列依据与办理记录核对
-/
def check_dab818efd14d_38 : Rule :=
  ⟨"各部门、各单位", .duty, .rule, "按照有关规定", "向社会公开以下预算绩效管理相关信息"⟩
theorem rule_dab818efd14d_38 (e : Evidence) :
    review check_dab818efd14d_38 e = .matched ↔ confirmed check_dab818efd14d_38 e :=
  matched_iff check_dab818efd14d_38 e
example : tests check_dab818efd14d_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第三十九条（节选）　旗县级以上人民政府财政部门应当按照有关规定向社会公开以下内容，
明列依据与办理记录核对
-/
def check_dab818efd14d_39 : Rule :=
  ⟨"旗县级以上人民政府财政部门", .duty, .rule, "按照有关规定", "向社会公开以下内容"⟩
theorem rule_dab818efd14d_39 (e : Evidence) :
    review check_dab818efd14d_39 e = .matched ↔ confirmed check_dab818efd14d_39 e :=
  matched_iff check_dab818efd14d_39 e
example : tests check_dab818efd14d_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第五条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩应当依照法律、法规、规章和食品安全标准从事生产经营活动，
明列依据与办理记录核对
-/
def check_0c1b0e5c5225_5 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩", .duty, .standard, "依照法律、法规、规章和食品安全标准", "从事生产经营活动"⟩
theorem rule_0c1b0e5c5225_5 (e : Evidence) :
    review check_0c1b0e5c5225_5 e = .matched ↔ confirmed check_0c1b0e5c5225_5 e :=
  matched_iff check_0c1b0e5c5225_5 e
example : tests check_0c1b0e5c5225_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
