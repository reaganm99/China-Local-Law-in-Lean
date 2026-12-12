import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第十八条（节选）　犬只感染或者疑似感染狂犬病的，养犬人应当立即采取隔离控制措施，
立即办理
-/
def check_039b165116c3_18 : Rule := ⟨.time, "犬只感染或者疑似感染狂犬病的，养犬人", "立即", "采取隔离控制措施"⟩
theorem rule_039b165116c3_18 (e : Evidence) :
    review check_039b165116c3_18 e = .complete ↔ fulfilled check_039b165116c3_18 e :=
  complete_iff check_039b165116c3_18 e
example : tests check_039b165116c3_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第十九条（节选）　犬只死亡的，养犬人应当按照国家有关规定进行无害化处理。
依指定依据办理
-/
def check_039b165116c3_19 : Rule := ⟨.basis, "犬只死亡的，养犬人", "按照国家有关规定", "进行无害化处理"⟩
theorem rule_039b165116c3_19 (e : Evidence) :
    review check_039b165116c3_19 e = .complete ↔ fulfilled check_039b165116c3_19 e :=
  complete_iff check_039b165116c3_19 e
example : tests check_039b165116c3_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第十二条（节选）　挖掘施工中发现技术资料未标明的地下管线、管线位置与实际情况不符或者发生管线损坏事故的，施工方应当立即停止施工，
立即办理
-/
def check_8fee130c769f_12 : Rule := ⟨.time, "挖掘施工中发现技术资料未标明的地下管线、管线位置与实际情况不符或者发生管线损坏事故的，施工方", "立即", "停止施工"⟩
theorem rule_8fee130c769f_12 (e : Evidence) :
    review check_8fee130c769f_12 e = .complete ↔ fulfilled check_8fee130c769f_12 e :=
  complete_iff check_8fee130c769f_12 e
example : tests check_8fee130c769f_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第十八条（节选）　在居民住宅小区业主共有的和公园、广场、步行街等公共场所的道路、场地上挖掘回填后，挖掘单位或者个人应当及时告知业主委员会、物业服务企业、社区或者公共场所的所有人、管理人，
及时办理
-/
def check_8fee130c769f_18 : Rule := ⟨.time, "在居民住宅小区业主共有的和公园、广场、步行街等公共场所的道路、场地上挖掘回填后，挖掘单位或者个人", "及时", "告知业主委员会、物业服务企业、社区或者公共场所的所有人、管理人"⟩
theorem rule_8fee130c769f_18 (e : Evidence) :
    review check_8fee130c769f_18 e = .complete ↔ fulfilled check_8fee130c769f_18 e :=
  complete_iff check_8fee130c769f_18 e
example : tests check_8fee130c769f_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
