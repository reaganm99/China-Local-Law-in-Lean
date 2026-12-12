import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第十六条（节选）　市人民政府生态环境主管部门应当向社会公布有关海洋环境保护事项的举报和投诉电话、信箱、电子邮件地址等信息，
社会公开
-/
def check_461eca087b79_16 : Rule := ⟨.publicNotice, "市人民政府生态环境主管部门", "向社会", "公布有关海洋环境保护事项的举报和投诉电话、信箱、电子邮件地址等信息"⟩
theorem rule_461eca087b79_16 (e : Evidence) :
    review check_461eca087b79_16 e = .complete ↔ fulfilled check_461eca087b79_16 e :=
  complete_iff check_461eca087b79_16 e
example : tests check_461eca087b79_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第二十三条（节选）　海岸工程和海洋工程建设项目，应当按照国家有关规定进行环境影响评价和环境保护设施验收。
依指定依据办理
-/
def check_461eca087b79_23 : Rule := ⟨.basis, "海岸工程和海洋工程建设项目，", "按照国家有关规定", "进行环境影响评价和环境保护设施验收"⟩
theorem rule_461eca087b79_23 (e : Evidence) :
    review check_461eca087b79_23 e = .complete ↔ fulfilled check_461eca087b79_23 e :=
  complete_iff check_461eca087b79_23 e
example : tests check_461eca087b79_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第七条（节选）　生态环境行政主管部门对举报或者控告，应当及时依法处理。
及时办理
-/
def check_3158c292a873_7 : Rule := ⟨.time, "生态环境行政主管部门对举报或者控告，", "及时", "依法处理"⟩
theorem rule_3158c292a873_7 (e : Evidence) :
    review check_3158c292a873_7 e = .complete ↔ fulfilled check_3158c292a873_7 e :=
  complete_iff check_3158c292a873_7 e
example : tests check_3158c292a873_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第十七条（节选）　因科学研究、公众展示展演或者其他特殊情况，需要出售、购买、利用海龟及其制品的，应当按照国家和本省的相关规定申请批准，
依指定依据办理
-/
def check_3158c292a873_17 : Rule := ⟨.basis, "因科学研究、公众展示展演或者其他特殊情况，需要出售、购买、利用海龟及其制品的，", "按照国家和本省的相关规定", "申请批准"⟩
theorem rule_3158c292a873_17 (e : Evidence) :
    review check_3158c292a873_17 e = .complete ↔ fulfilled check_3158c292a873_17 e :=
  complete_iff check_3158c292a873_17 e
example : tests check_3158c292a873_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第十九条（节选）　发现海龟受伤、患病、受困、死亡等情况需要救护或者处理的，应当及时报告生态环境行政主管部门，
及时办理
-/
def check_3158c292a873_19 : Rule := ⟨.time, "发现海龟受伤、患病、受困、死亡等情况需要救护或者处理的，", "及时", "报告生态环境行政主管部门"⟩
theorem rule_3158c292a873_19 (e : Evidence) :
    review check_3158c292a873_19 e = .complete ↔ fulfilled check_3158c292a873_19 e :=
  complete_iff check_3158c292a873_19 e
example : tests check_3158c292a873_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第二十条（节选）　生活垃圾应当按照有关法律、法规的规定进行无害化处置和资源化利用。
依指定依据办理
-/
def check_1ce80707bce2_20 : Rule := ⟨.basis, "生活垃圾", "按照有关法律、法规的规定", "进行无害化处置和资源化利用"⟩
theorem rule_1ce80707bce2_20 (e : Evidence) :
    review check_1ce80707bce2_20 e = .complete ↔ fulfilled check_1ce80707bce2_20 e :=
  complete_iff check_1ce80707bce2_20 e
example : tests check_1ce80707bce2_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
