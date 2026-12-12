import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第三十三条（节选）　犬只伤害他人的，养犬人应当立即将受害人送到医疗卫生机构进行诊治，
立即办理
-/
def check_30107d6f4044_33 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送到医疗卫生机构进行诊治"⟩
theorem rule_30107d6f4044_33 (e : Evidence) :
    review check_30107d6f4044_33 e = .complete ↔ fulfilled check_30107d6f4044_33 e :=
  complete_iff check_30107d6f4044_33 e
example : tests check_30107d6f4044_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第三十四条（节选）　养犬人发现饲养的犬只感染或者疑似感染狂犬病的，应当立即采取隔离等控制措施，
立即办理
-/
def check_30107d6f4044_34 : Rule := ⟨.time, "养犬人发现饲养的犬只感染或者疑似感染狂犬病的，", "立即", "采取隔离等控制措施"⟩
theorem rule_30107d6f4044_34 (e : Evidence) :
    review check_30107d6f4044_34 e = .complete ↔ fulfilled check_30107d6f4044_34 e :=
  complete_iff check_30107d6f4044_34 e
example : tests check_30107d6f4044_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当定期向社会发布古树名木保护信息，
周期办理
-/
def check_a498fa4a2b5b_8 : Rule := ⟨.period, "市、县（市、区）人民政府及其有关部门", "定期", "向社会发布古树名木保护信息"⟩
theorem rule_a498fa4a2b5b_8 (e : Evidence) :
    review check_a498fa4a2b5b_8 e = .complete ↔ fulfilled check_a498fa4a2b5b_8 e :=
  complete_iff check_a498fa4a2b5b_8 e
example : tests check_a498fa4a2b5b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第十九条（节选）　市、县（市、区）古树名木行政主管部门应当无偿向日常养护责任人提供必要的养护知识培训和技术指导。
无偿办理
-/
def check_a498fa4a2b5b_19 : Rule := ⟨.free, "市、县（市、区）古树名木行政主管部门", "无偿", "向日常养护责任人提供必要的养护知识培训和技术指导"⟩
theorem rule_a498fa4a2b5b_19 (e : Evidence) :
    review check_a498fa4a2b5b_19 e = .complete ↔ fulfilled check_a498fa4a2b5b_19 e :=
  complete_iff check_a498fa4a2b5b_19 e
example : tests check_a498fa4a2b5b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第二十条（节选）　市、县（市、区）古树名木行政主管部门应当定期组织专业技术人员或者通过购买服务的方式对古树名木进行专业养护。
周期办理
-/
def check_a498fa4a2b5b_20 : Rule := ⟨.period, "市、县（市、区）古树名木行政主管部门", "定期", "组织专业技术人员或者通过购买服务的方式对古树名木进行专业养护"⟩
theorem rule_a498fa4a2b5b_20 (e : Evidence) :
    review check_a498fa4a2b5b_20 e = .complete ↔ fulfilled check_a498fa4a2b5b_20 e :=
  complete_iff check_a498fa4a2b5b_20 e
example : tests check_a498fa4a2b5b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第八条（节选）　市、县（市、区）人民政府住房和城乡建设部门应当会同自然资源、水务等部门编制海绵城市专项规划，
会同办理
-/
def check_472b7fc01d59_8 : Rule := ⟨.joint, "市、县（市、区）人民政府住房和城乡建设部门", "会同自然资源、水务等部门", "编制海绵城市专项规划"⟩
theorem rule_472b7fc01d59_8 (e : Evidence) :
    review check_472b7fc01d59_8 e = .complete ↔ fulfilled check_472b7fc01d59_8 e :=
  complete_iff check_472b7fc01d59_8 e
example : tests check_472b7fc01d59_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第二十三条（节选）　被检查的单位和个人应当如实反映情况，
如实提供
-/
def check_a55d12502045_23 : Rule := ⟨.truthful, "被检查的单位和个人", "如实", "反映情况"⟩
theorem rule_a55d12502045_23 (e : Evidence) :
    review check_a55d12502045_23 e = .complete ↔ fulfilled check_a55d12502045_23 e :=
  complete_iff check_a55d12502045_23 e
example : tests check_a55d12502045_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
