import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第六十八条（节选）　自治区人民代表大会通过的法规、决议、决定和发布的公告等，应当及时在自治区人民代表大会常务委员会公报、宁夏人大网、宁夏日报上刊载。
及时办理
-/
def check_86c365e18969_68 : Rule := ⟨.time, "自治区人民代表大会通过的法规、决议、决定和发布的公告等，", "及时", "在自治区人民代表大会常务委员会公报、宁夏人大网、宁夏日报上刊载"⟩
theorem rule_86c365e18969_68 (e : Evidence) :
    review check_86c365e18969_68 e = .complete ↔ fulfilled check_86c365e18969_68 e :=
  complete_iff check_86c365e18969_68 e
example : tests check_86c365e18969_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第五十六条（节选）　对突发急病的人员，应当立即通知急救机构进行救治。
立即办理
-/
def check_719fa6e5c2d3_56 : Rule := ⟨.time, "对突发急病的人员，", "立即", "通知急救机构进行救治"⟩
theorem rule_719fa6e5c2d3_56 (e : Evidence) :
    review check_719fa6e5c2d3_56 e = .complete ↔ fulfilled check_719fa6e5c2d3_56 e :=
  complete_iff check_719fa6e5c2d3_56 e
example : tests check_719fa6e5c2d3_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第七十条（节选）　有关单位、个人应当如实说明并提供真实材料。
如实提供
-/
def check_719fa6e5c2d3_70 : Rule := ⟨.truthful, "有关单位、个人", "如实", "说明并提供真实材料"⟩
theorem rule_719fa6e5c2d3_70 (e : Evidence) :
    review check_719fa6e5c2d3_70 e = .complete ↔ fulfilled check_719fa6e5c2d3_70 e :=
  complete_iff check_719fa6e5c2d3_70 e
example : tests check_719fa6e5c2d3_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第七十二条（节选）　其他单位对在工作中发现的需要救助的家庭或者人员，应当及时告知乡镇人民政府、街道办事处或者县级以上人民政府社会救助管理部门。
及时办理
-/
def check_719fa6e5c2d3_72 : Rule := ⟨.time, "其他单位对在工作中发现的需要救助的家庭或者人员，", "及时", "告知乡镇人民政府、街道办事处或者县级以上人民政府社会救助管理部门"⟩
theorem rule_719fa6e5c2d3_72 (e : Evidence) :
    review check_719fa6e5c2d3_72 e = .complete ↔ fulfilled check_719fa6e5c2d3_72 e :=
  complete_iff check_719fa6e5c2d3_72 e
example : tests check_719fa6e5c2d3_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
