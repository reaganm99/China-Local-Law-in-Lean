import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第三十二条（节选）　公告、法规文本以及草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报、吴忠人大网和吴忠日报上刊登。
及时办理
-/
def check_de56739a2c3a_32 : Rule := ⟨.time, "公告、法规文本以及草案的说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报、吴忠人大网和吴忠日报上刊登"⟩
theorem rule_de56739a2c3a_32 (e : Evidence) :
    review check_de56739a2c3a_32 e = .complete ↔ fulfilled check_de56739a2c3a_32 e :=
  complete_iff check_de56739a2c3a_32 e
example : tests check_de56739a2c3a_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第二十八条（节选）　活动期间，根据市、县（市、区）人民政府的要求，机关、事业单位的专用停车场应当免费向公众开放，
免费办理
-/
def check_566527715ce2_28 : Rule := ⟨.free, "活动期间，根据市、县（市、区）人民政府的要求，机关、事业单位的专用停车场", "免费", "向公众开放"⟩
theorem rule_566527715ce2_28 (e : Evidence) :
    review check_566527715ce2_28 e = .complete ↔ fulfilled check_566527715ce2_28 e :=
  complete_iff check_566527715ce2_28 e
example : tests check_566527715ce2_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文节选
第九条（节选）　市、县级人民政府有关部门应当会同气象主管机构建立联合会商、联防联控工作机制，
会同办理
-/
def check_bc29fc91a236_9 : Rule := ⟨.joint, "市、县级人民政府有关部门", "会同气象主管机构", "建立联合会商、联防联控工作机制"⟩
theorem rule_bc29fc91a236_9 (e : Evidence) :
    review check_bc29fc91a236_9 e = .complete ↔ fulfilled check_bc29fc91a236_9 e :=
  complete_iff check_bc29fc91a236_9 e
example : tests check_bc29fc91a236_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第十一条（节选）　市、县级人民政府文化行政主管部门应当会同有关部门编制红色文化遗址保护规划，
会同办理
-/
def check_7dbe70dc532a_11 : Rule := ⟨.joint, "市、县级人民政府文化行政主管部门", "会同有关部门", "编制红色文化遗址保护规划"⟩
theorem rule_7dbe70dc532a_11 (e : Evidence) :
    review check_7dbe70dc532a_11 e = .complete ↔ fulfilled check_7dbe70dc532a_11 e :=
  complete_iff check_7dbe70dc532a_11 e
example : tests check_7dbe70dc532a_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第二十三条（节选）　红色文化遗址出现重大险情，县级人民政府文化行政主管部门应当及时采取抢救性措施予以保护。
及时办理
-/
def check_7dbe70dc532a_23 : Rule := ⟨.time, "红色文化遗址出现重大险情，县级人民政府文化行政主管部门", "及时", "采取抢救性措施予以保护"⟩
theorem rule_7dbe70dc532a_23 (e : Evidence) :
    review check_7dbe70dc532a_23 e = .complete ↔ fulfilled check_7dbe70dc532a_23 e :=
  complete_iff check_7dbe70dc532a_23 e
example : tests check_7dbe70dc532a_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
