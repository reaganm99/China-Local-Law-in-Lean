import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第八条（节选）　城市管理部门应当向社会公布养犬登记办理场所，
社会公开
-/
def check_1697c28ebab5_8 : Rule := ⟨.publicNotice, "城市管理部门", "向社会", "公布养犬登记办理场所"⟩
theorem rule_1697c28ebab5_8 (e : Evidence) :
    review check_1697c28ebab5_8 e = .complete ↔ fulfilled check_1697c28ebab5_8 e :=
  complete_iff check_1697c28ebab5_8 e
example : tests check_1697c28ebab5_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第十九条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_1697c28ebab5_19 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_1697c28ebab5_19 (e : Evidence) :
    review check_1697c28ebab5_19 e = .complete ↔ fulfilled check_1697c28ebab5_19 e :=
  complete_iff check_1697c28ebab5_19 e
example : tests check_1697c28ebab5_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第二十一条（节选）　养犬人发现饲养的犬只感染或者疑似感染狂犬病的，应当立即采取隔离等控制措施，
立即办理
-/
def check_1697c28ebab5_21 : Rule := ⟨.time, "养犬人发现饲养的犬只感染或者疑似感染狂犬病的，", "立即", "采取隔离等控制措施"⟩
theorem rule_1697c28ebab5_21 (e : Evidence) :
    review check_1697c28ebab5_21 e = .complete ↔ fulfilled check_1697c28ebab5_21 e :=
  complete_iff check_1697c28ebab5_21 e
example : tests check_1697c28ebab5_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文节选
第十九条（节选）　农药经营者和使用者应当及时回收农药包装废弃物，
及时办理
-/
def check_d8cbff785e51_19 : Rule := ⟨.time, "农药经营者和使用者", "及时", "回收农药包装废弃物"⟩
theorem rule_d8cbff785e51_19 (e : Evidence) :
    review check_d8cbff785e51_19 e = .complete ↔ fulfilled check_d8cbff785e51_19 e :=
  complete_iff check_d8cbff785e51_19 e
example : tests check_d8cbff785e51_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第二十一条（节选）　有关行政执法部门应当及时受理餐饮浪费行为的投诉举报，
及时办理
-/
def check_68630ddc37b0_21 : Rule := ⟨.time, "有关行政执法部门", "及时", "受理餐饮浪费行为的投诉举报"⟩
theorem rule_68630ddc37b0_21 (e : Evidence) :
    review check_68630ddc37b0_21 e = .complete ↔ fulfilled check_68630ddc37b0_21 e :=
  complete_iff check_68630ddc37b0_21 e
example : tests check_68630ddc37b0_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第十条（节选）　工程竣工后，应当及时清理垃圾，
及时办理
-/
def check_11481a4da9fc_10 : Rule := ⟨.time, "工程竣工后，", "及时", "清理垃圾"⟩
theorem rule_11481a4da9fc_10 (e : Evidence) :
    review check_11481a4da9fc_10 e = .complete ↔ fulfilled check_11481a4da9fc_10 e :=
  complete_iff check_11481a4da9fc_10 e
example : tests check_11481a4da9fc_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第十七条（节选）　文化和旅游主管部门应当会同相关部门加强代表性传承人队伍建设，
会同办理
-/
def check_d51081f77de1_17 : Rule := ⟨.joint, "文化和旅游主管部门", "会同相关部门", "加强代表性传承人队伍建设"⟩
theorem rule_d51081f77de1_17 (e : Evidence) :
    review check_d51081f77de1_17 e = .complete ↔ fulfilled check_d51081f77de1_17 e :=
  complete_iff check_d51081f77de1_17 e
example : tests check_d51081f77de1_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第二十三条（节选）　市住房城乡建设部门应当定期组织有关部门、屯溪老街保护专家咨询组织成员对屯溪老街的保护情况进行检查与评估，
周期办理
-/
def check_0a4f9a15755d_23 : Rule := ⟨.period, "市住房城乡建设部门", "定期", "组织有关部门、屯溪老街保护专家咨询组织成员对屯溪老街的保护情况进行检查与评估"⟩
theorem rule_0a4f9a15755d_23 (e : Evidence) :
    review check_0a4f9a15755d_23 e = .complete ↔ fulfilled check_0a4f9a15755d_23 e :=
  complete_iff check_0a4f9a15755d_23 e
example : tests check_0a4f9a15755d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第十二条（节选）　古建筑有损毁危险时，保护责任人应当立即采取必要的措施对古建筑进行抢险加固，
立即办理
-/
def check_3fbcb742542d_12 : Rule := ⟨.time, "古建筑有损毁危险时，保护责任人", "立即", "采取必要的措施对古建筑进行抢险加固"⟩
theorem rule_3fbcb742542d_12 (e : Evidence) :
    review check_3fbcb742542d_12 e = .complete ↔ fulfilled check_3fbcb742542d_12 e :=
  complete_iff check_3fbcb742542d_12 e
example : tests check_3fbcb742542d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
