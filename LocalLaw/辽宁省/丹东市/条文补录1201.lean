import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第七十三条（节选）　地方性法规经批准后，由常务委员会发布公告予以公布，法规文本应当及时在《丹东日报》刊登，
及时办理
-/
def check_ceb1fe453721_73 : Rule := ⟨.time, "地方性法规经批准后，由常务委员会发布公告予以公布，法规文本", "及时", "在《丹东日报》刊登"⟩
theorem rule_ceb1fe453721_73 (e : Evidence) :
    review check_ceb1fe453721_73 e = .complete ↔ fulfilled check_ceb1fe453721_73 e :=
  complete_iff check_ceb1fe453721_73 e
example : tests check_ceb1fe453721_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第二十一条（节选）　病死或者死因不明的动物尸体应当按照有关规定进行无害化处理。
依指定依据办理
-/
def check_78f27b9850b9_21 : Rule := ⟨.basis, "病死或者死因不明的动物尸体", "按照有关规定", "进行无害化处理"⟩
theorem rule_78f27b9850b9_21 (e : Evidence) :
    review check_78f27b9850b9_21 e = .complete ↔ fulfilled check_78f27b9850b9_21 e :=
  complete_iff check_78f27b9850b9_21 e
example : tests check_78f27b9850b9_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第十八条（节选）　城乡规划组织编制、审批机关应当按照相关法律法规规定进行批准前公示和批准后公布。
依指定依据办理
-/
def check_afed4ad3c930_18 : Rule := ⟨.basis, "城乡规划组织编制、审批机关", "按照相关法律法规规定", "进行批准前公示和批准后公布"⟩
theorem rule_afed4ad3c930_18 (e : Evidence) :
    review check_afed4ad3c930_18 e = .complete ↔ fulfilled check_afed4ad3c930_18 e :=
  complete_iff check_afed4ad3c930_18 e
example : tests check_afed4ad3c930_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第四十五条（节选）　市、县（市）、乡、镇人民政府应当每年向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，
逐年办理
-/
def check_afed4ad3c930_45 : Rule := ⟨.period, "市、县（市）、乡、镇人民政府", "每年", "向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况"⟩
theorem rule_afed4ad3c930_45 (e : Evidence) :
    review check_afed4ad3c930_45 e = .complete ↔ fulfilled check_afed4ad3c930_45 e :=
  complete_iff check_afed4ad3c930_45 e
example : tests check_afed4ad3c930_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第二十九条（节选）　恢复供热的供热设施，供热单位应当及时开启系统，
及时办理
-/
def check_428261599381_29 : Rule := ⟨.time, "恢复供热的供热设施，供热单位", "及时", "开启系统"⟩
theorem rule_428261599381_29 (e : Evidence) :
    review check_428261599381_29 e = .complete ↔ fulfilled check_428261599381_29 e :=
  complete_iff check_428261599381_29 e
example : tests check_428261599381_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第二十四条（节选）　气象探测活动所获得的气象探测资料，应当按照国家规定向有关气象主管机构汇交。
依指定依据办理
-/
def check_a57559c58517_24 : Rule := ⟨.basis, "气象探测活动所获得的气象探测资料，", "按照国家规定", "向有关气象主管机构汇交"⟩
theorem rule_a57559c58517_24 (e : Evidence) :
    review check_a57559c58517_24 e = .complete ↔ fulfilled check_a57559c58517_24 e :=
  complete_iff check_a57559c58517_24 e
example : tests check_a57559c58517_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第十九条（节选）　市、县水行政主管部门应当会同有关部门编制区域防洪规划、河道整治规划，
会同办理
-/
def check_094012389146_19 : Rule := ⟨.joint, "市、县水行政主管部门", "会同有关部门", "编制区域防洪规划、河道整治规划"⟩
theorem rule_094012389146_19 (e : Evidence) :
    review check_094012389146_19 e = .complete ↔ fulfilled check_094012389146_19 e :=
  complete_iff check_094012389146_19 e
example : tests check_094012389146_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第十条（节选）　县（市）区文化和旅游主管部门应当会同本级退役军人事务、住房和城乡建设、档案、民政、党史等部门组织开展本行政区域内红色资源调查工作，
会同办理
-/
def check_c4f8dae6f95c_10 : Rule := ⟨.joint, "县（市）区文化和旅游主管部门", "会同本级退役军人事务、住房和城乡建设、档案、民政、党史等部门", "组织开展本行政区域内红色资源调查工作"⟩
theorem rule_c4f8dae6f95c_10 (e : Evidence) :
    review check_c4f8dae6f95c_10 e = .complete ↔ fulfilled check_c4f8dae6f95c_10 e :=
  complete_iff check_c4f8dae6f95c_10 e
example : tests check_c4f8dae6f95c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第十三条（节选）　对建设、管理和保护自然保护区以及在有关执法、科研等工作中作出贡献的单位和个人，丹东市人民政府或者自然保护区管理机构应当按照有关规定给予表彰奖励。
依指定依据办理
-/
def check_402e035083e1_13 : Rule := ⟨.basis, "对建设、管理和保护自然保护区以及在有关执法、科研等工作中作出贡献的单位和个人，丹东市人民政府或者自然保护区管理机构", "按照有关规定", "给予表彰奖励"⟩
theorem rule_402e035083e1_13 (e : Evidence) :
    review check_402e035083e1_13 e = .complete ↔ fulfilled check_402e035083e1_13 e :=
  complete_iff check_402e035083e1_13 e
example : tests check_402e035083e1_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
