import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第三十条（节选）　被责令停止施工作业的单位和个人应当立即执行有关的应急措施。
立即办理
-/
def check_729396205fcc_30 : Rule := ⟨.time, "被责令停止施工作业的单位和个人", "立即", "执行有关的应急措施"⟩
theorem rule_729396205fcc_30 (e : Evidence) :
    review check_729396205fcc_30 e = .complete ↔ fulfilled check_729396205fcc_30 e :=
  complete_iff check_729396205fcc_30 e
example : tests check_729396205fcc_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第二十三条（节选）　建立志愿服务记录、评价、时间储蓄制度，志愿服务组织应当如实记录志愿者志愿服务信息。
如实提供
-/
def check_9c19719dea49_23 : Rule := ⟨.truthful, "建立志愿服务记录、评价、时间储蓄制度，志愿服务组织", "如实", "记录志愿者志愿服务信息"⟩
theorem rule_9c19719dea49_23 (e : Evidence) :
    review check_9c19719dea49_23 e = .complete ↔ fulfilled check_9c19719dea49_23 e :=
  complete_iff check_9c19719dea49_23 e
example : tests check_9c19719dea49_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第二十四条（节选）　取得特许经营权的单位应当定期将转移联单报送城市管理和综合执法主管部门。
周期办理
-/
def check_6b431ce82e03_24 : Rule := ⟨.period, "取得特许经营权的单位", "定期", "将转移联单报送城市管理和综合执法主管部门"⟩
theorem rule_6b431ce82e03_24 (e : Evidence) :
    review check_6b431ce82e03_24 e = .complete ↔ fulfilled check_6b431ce82e03_24 e :=
  complete_iff check_6b431ce82e03_24 e
example : tests check_6b431ce82e03_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第二十四条（节选）　畜禽养殖场、养殖小区、畜禽养殖专业户、小型畜禽养殖户、受委托的负责畜禽养殖废弃物综合利用和无害化处理的第三方，应当及时对畜禽养殖粪污等进行收集、贮存、清运及处理，
及时办理
-/
def check_dde632f7bb66_24 : Rule := ⟨.time, "畜禽养殖场、养殖小区、畜禽养殖专业户、小型畜禽养殖户、受委托的负责畜禽养殖废弃物综合利用和无害化处理的第三方，", "及时", "对畜禽养殖粪污等进行收集、贮存、清运及处理"⟩
theorem rule_dde632f7bb66_24 (e : Evidence) :
    review check_dde632f7bb66_24 e = .complete ↔ fulfilled check_dde632f7bb66_24 e :=
  complete_iff check_dde632f7bb66_24 e
example : tests check_dde632f7bb66_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
