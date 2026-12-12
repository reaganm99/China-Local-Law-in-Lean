import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第十七条（节选）　市人民政府法制工作机构应当及时跟踪了解市人民政府各部门落实立法计划的情况，
及时办理
-/
def check_e95efa563557_17 : Rule := ⟨.time, "市人民政府法制工作机构", "及时", "跟踪了解市人民政府各部门落实立法计划的情况"⟩
theorem rule_e95efa563557_17 (e : Evidence) :
    review check_e95efa563557_17 e = .complete ↔ fulfilled check_e95efa563557_17 e :=
  complete_iff check_e95efa563557_17 e
example : tests check_e95efa563557_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第五十三条（节选）　地方性法规公布后，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报上全文刊载，
及时办理
-/
def check_e95efa563557_53 : Rule := ⟨.time, "地方性法规公布后，法规文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报上全文刊载"⟩
theorem rule_e95efa563557_53 (e : Evidence) :
    review check_e95efa563557_53 e = .complete ↔ fulfilled check_e95efa563557_53 e :=
  complete_iff check_e95efa563557_53 e
example : tests check_e95efa563557_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第五十九条（节选）　地方性法规施行后，上位法制定、修改或者废止的，实施地方性法规的机关、组织应当及时对地方性法规进行清理，
及时办理
-/
def check_e95efa563557_59 : Rule := ⟨.time, "地方性法规施行后，上位法制定、修改或者废止的，实施地方性法规的机关、组织", "及时", "对地方性法规进行清理"⟩
theorem rule_e95efa563557_59 (e : Evidence) :
    review check_e95efa563557_59 e = .complete ↔ fulfilled check_e95efa563557_59 e :=
  complete_iff check_e95efa563557_59 e
example : tests check_e95efa563557_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第二十六条（节选）　犬只伤害他人的，养犬人或者携犬人应当立即将被伤害人送医疗卫生机构诊治，
立即办理
-/
def check_703164445cdc_26 : Rule := ⟨.time, "犬只伤害他人的，养犬人或者携犬人", "立即", "将被伤害人送医疗卫生机构诊治"⟩
theorem rule_703164445cdc_26 (e : Evidence) :
    review check_703164445cdc_26 e = .complete ↔ fulfilled check_703164445cdc_26 e :=
  complete_iff check_703164445cdc_26 e
example : tests check_703164445cdc_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第十七条（节选）　住建部门、卫生健康行政主管部门应当向社会公布投诉、举报电话，
社会公开
-/
def check_8bd34c755d81_17 : Rule := ⟨.publicNotice, "住建部门、卫生健康行政主管部门", "向社会", "公布投诉、举报电话"⟩
theorem rule_8bd34c755d81_17 (e : Evidence) :
    review check_8bd34c755d81_17 e = .complete ↔ fulfilled check_8bd34c755d81_17 e :=
  complete_iff check_8bd34c755d81_17 e
example : tests check_8bd34c755d81_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第二十九条（节选）　因节假日、大型群众活动等原因造成游客数量上升而出现安全隐患的，或者出现紧急情况的，公园管理单位应当立即启动应急预案，
立即办理
-/
def check_88088082a1b0_29 : Rule := ⟨.time, "因节假日、大型群众活动等原因造成游客数量上升而出现安全隐患的，或者出现紧急情况的，公园管理单位", "立即", "启动应急预案"⟩
theorem rule_88088082a1b0_29 (e : Evidence) :
    review check_88088082a1b0_29 e = .complete ↔ fulfilled check_88088082a1b0_29 e :=
  complete_iff check_88088082a1b0_29 e
example : tests check_88088082a1b0_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第二十二条（节选）　主要街道和重要景观区域内的建（构）筑物和公共设施应当按照市、县（市、区）人民政府的规定设置景观灯光设施，
依指定依据办理
-/
def check_d944cdefc289_22 : Rule := ⟨.basis, "主要街道和重要景观区域内的建（构）筑物和公共设施", "按照市、县（市、区）人民政府的规定", "设置景观灯光设施"⟩
theorem rule_d944cdefc289_22 (e : Evidence) :
    review check_d944cdefc289_22 e = .complete ↔ fulfilled check_d944cdefc289_22 e :=
  complete_iff check_d944cdefc289_22 e
example : tests check_d944cdefc289_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第三十二条（节选）　工业固体废物、医疗垃圾及危险废物应当按照有关规定管理和处置，
依指定依据办理
-/
def check_d944cdefc289_32 : Rule := ⟨.basis, "工业固体废物、医疗垃圾及危险废物", "按照有关规定", "管理和处置"⟩
theorem rule_d944cdefc289_32 (e : Evidence) :
    review check_d944cdefc289_32 e = .complete ↔ fulfilled check_d944cdefc289_32 e :=
  complete_iff check_d944cdefc289_32 e
example : tests check_d944cdefc289_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第三十七条（节选）　停工场地应当及时整理并做必要覆盖。
及时办理
-/
def check_d944cdefc289_37 : Rule := ⟨.time, "停工场地", "及时", "整理并做必要覆盖"⟩
theorem rule_d944cdefc289_37 (e : Evidence) :
    review check_d944cdefc289_37 e = .complete ↔ fulfilled check_d944cdefc289_37 e :=
  complete_iff check_d944cdefc289_37 e
example : tests check_d944cdefc289_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第十四条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_4ebd1e790f6a_14 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_4ebd1e790f6a_14 (e : Evidence) :
    review check_4ebd1e790f6a_14 e = .complete ↔ fulfilled check_4ebd1e790f6a_14 e :=
  complete_iff check_4ebd1e790f6a_14 e
example : tests check_4ebd1e790f6a_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文节选
第十二条（节选）　其他防雷装置应当每年检测一次。
逐年办理
-/
def check_b8e60fc5a8aa_12 : Rule := ⟨.period, "其他防雷装置", "每年", "检测一次"⟩
theorem rule_b8e60fc5a8aa_12 (e : Evidence) :
    review check_b8e60fc5a8aa_12 e = .complete ↔ fulfilled check_b8e60fc5a8aa_12 e :=
  complete_iff check_b8e60fc5a8aa_12 e
example : tests check_b8e60fc5a8aa_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
