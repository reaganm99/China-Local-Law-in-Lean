import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第九条（节选）　东风堰遗产保护管理机构应当会同有关主管部门开展遗产资源调查，
会同办理
-/
def check_62cc8d957b21_9 : Rule := ⟨.joint, "东风堰遗产保护管理机构", "会同有关主管部门", "开展遗产资源调查"⟩
theorem rule_62cc8d957b21_9 (e : Evidence) :
    review check_62cc8d957b21_9 e = .complete ↔ fulfilled check_62cc8d957b21_9 e :=
  complete_iff check_62cc8d957b21_9 e
example : tests check_62cc8d957b21_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第二十九条（节选）　有关行政主管部门应当及时将处理情况通报绿心管理机构。
及时办理
-/
def check_d878293bde03_29 : Rule := ⟨.time, "有关行政主管部门", "及时", "将处理情况通报绿心管理机构"⟩
theorem rule_d878293bde03_29 (e : Evidence) :
    review check_d878293bde03_29 e = .complete ↔ fulfilled check_d878293bde03_29 e :=
  complete_iff check_d878293bde03_29 e
example : tests check_d878293bde03_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第十条（节选）　市国土空间总体规划依法调整后，主城区范围内的详细规划应当及时修改并公布实施。
及时办理
-/
def check_df4e2491fc71_10 : Rule := ⟨.time, "市国土空间总体规划依法调整后，主城区范围内的详细规划", "及时", "修改并公布实施"⟩
theorem rule_df4e2491fc71_10 (e : Evidence) :
    review check_df4e2491fc71_10 e = .complete ↔ fulfilled check_df4e2491fc71_10 e :=
  complete_iff check_df4e2491fc71_10 e
example : tests check_df4e2491fc71_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第十一条（节选）　市、区人民政府应当根据法律、法规和国家、省有关规定建立主城区相关专项规划的目录清单管理制度，
依指定依据办理
-/
def check_df4e2491fc71_11 : Rule := ⟨.basis, "市、区人民政府", "根据法律、法规和国家、省有关规定", "建立主城区相关专项规划的目录清单管理制度"⟩
theorem rule_df4e2491fc71_11 (e : Evidence) :
    review check_df4e2491fc71_11 e = .complete ↔ fulfilled check_df4e2491fc71_11 e :=
  complete_iff check_df4e2491fc71_11 e
example : tests check_df4e2491fc71_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第六条（节选）　有关行政机关应当向社会公布举报、投诉方式和途径，
社会公开
-/
def check_c7e8ba34d264_6 : Rule := ⟨.publicNotice, "有关行政机关", "向社会", "公布举报、投诉方式和途径"⟩
theorem rule_c7e8ba34d264_6 (e : Evidence) :
    review check_c7e8ba34d264_6 e = .complete ↔ fulfilled check_c7e8ba34d264_6 e :=
  complete_iff check_c7e8ba34d264_6 e
example : tests check_c7e8ba34d264_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第四条（节选）　村（居）民委员会协助乡（镇）人民政府、街道办事处和有关部门做好畜禽、水产养殖污染防治工作，发现污染环境的，应当及时制止并向属地乡（镇）人民政府、街道办事处或者有关部门报告。
及时办理
-/
def check_5e7772b01814_4 : Rule := ⟨.time, "村（居）民委员会协助乡（镇）人民政府、街道办事处和有关部门做好畜禽、水产养殖污染防治工作，发现污染环境的，", "及时", "制止并向属地乡（镇）人民政府、街道办事处或者有关部门报告"⟩
theorem rule_5e7772b01814_4 (e : Evidence) :
    review check_5e7772b01814_4 e = .complete ↔ fulfilled check_5e7772b01814_4 e :=
  complete_iff check_5e7772b01814_4 e
example : tests check_5e7772b01814_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第十三条（节选）　兽药包装及其他废弃物应当按照有关规定进行回收和无害化处理，
依指定依据办理
-/
def check_5e7772b01814_13 : Rule := ⟨.basis, "兽药包装及其他废弃物", "按照有关规定", "进行回收和无害化处理"⟩
theorem rule_5e7772b01814_13 (e : Evidence) :
    review check_5e7772b01814_13 e = .complete ↔ fulfilled check_5e7772b01814_13 e :=
  complete_iff check_5e7772b01814_13 e
example : tests check_5e7772b01814_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第十一条（节选）　市、县（市、区）人民政府应当及时公布本行政区域集中式饮用水水源保护区、准保护区的名称、范围、平面图及经纬度。
及时办理
-/
def check_ee8a81935659_11 : Rule := ⟨.time, "市、县（市、区）人民政府", "及时", "公布本行政区域集中式饮用水水源保护区、准保护区的名称、范围、平面图及经纬度"⟩
theorem rule_ee8a81935659_11 (e : Evidence) :
    review check_ee8a81935659_11 e = .complete ↔ fulfilled check_ee8a81935659_11 e :=
  complete_iff check_ee8a81935659_11 e
example : tests check_ee8a81935659_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第二十一条（节选）　监测结果应当定期向社会公开。
周期办理
-/
def check_ee8a81935659_21 : Rule := ⟨.period, "监测结果", "定期", "向社会公开"⟩
theorem rule_ee8a81935659_21 (e : Evidence) :
    review check_ee8a81935659_21 e = .complete ↔ fulfilled check_ee8a81935659_21 e :=
  complete_iff check_ee8a81935659_21 e
example : tests check_ee8a81935659_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第二十三条（节选）　风险源档案内的企业事业单位应当定期开展风险排查，
周期办理
-/
def check_ee8a81935659_23 : Rule := ⟨.period, "风险源档案内的企业事业单位", "定期", "开展风险排查"⟩
theorem rule_ee8a81935659_23 (e : Evidence) :
    review check_ee8a81935659_23 e = .complete ↔ fulfilled check_ee8a81935659_23 e :=
  complete_iff check_ee8a81935659_23 e
example : tests check_ee8a81935659_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第二十五条（节选）　企业事业单位发生事故或者其他突发性事件，造成或者可能造成水污染事故的，应当立即启动应急方案，
立即办理
-/
def check_ee8a81935659_25 : Rule := ⟨.time, "企业事业单位发生事故或者其他突发性事件，造成或者可能造成水污染事故的，", "立即", "启动应急方案"⟩
theorem rule_ee8a81935659_25 (e : Evidence) :
    review check_ee8a81935659_25 e = .complete ↔ fulfilled check_ee8a81935659_25 e :=
  complete_iff check_ee8a81935659_25 e
example : tests check_ee8a81935659_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第二十七条（节选）　峨眉山市人民政府应当会同峨眉山保护管理机构对农村住房建设的审批条件、审批程序、建筑风貌、监督管理等作出具体规定。
会同办理
-/
def check_6ddf28d3f5e0_27 : Rule := ⟨.joint, "峨眉山市人民政府", "会同峨眉山保护管理机构", "对农村住房建设的审批条件、审批程序、建筑风貌、监督管理等作出具体规定"⟩
theorem rule_6ddf28d3f5e0_27 (e : Evidence) :
    review check_6ddf28d3f5e0_27 e = .complete ↔ fulfilled check_6ddf28d3f5e0_27 e :=
  complete_iff check_6ddf28d3f5e0_27 e
example : tests check_6ddf28d3f5e0_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
