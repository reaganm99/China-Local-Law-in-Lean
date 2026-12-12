import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第二十条（节选）　年度立法计划项目一般不作调整，确需调整的，地方性法规案提案人应当书面说明理由，
书面方式
-/
def check_5d22049e413e_20 : Rule := ⟨.written, "年度立法计划项目一般不作调整，确需调整的，地方性法规案提案人", "书面", "说明理由"⟩
theorem rule_5d22049e413e_20 (e : Evidence) :
    review check_5d22049e413e_20 e = .complete ↔ fulfilled check_5d22049e413e_20 e :=
  complete_iff check_5d22049e413e_20 e
example : tests check_5d22049e413e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第六十一条（节选）　地方性法规公布后，法规文本以及法规草案的说明、审议结果报告等，应当及时在常务委员会公报、葫芦岛人大官方网站以及《葫芦岛日报》上刊载。
及时办理
-/
def check_5d22049e413e_61 : Rule := ⟨.time, "地方性法规公布后，法规文本以及法规草案的说明、审议结果报告等，", "及时", "在常务委员会公报、葫芦岛人大官方网站以及《葫芦岛日报》上刊载"⟩
theorem rule_5d22049e413e_61 (e : Evidence) :
    review check_5d22049e413e_61 e = .complete ↔ fulfilled check_5d22049e413e_61 e :=
  complete_iff check_5d22049e413e_61 e
example : tests check_5d22049e413e_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第十八条（节选）　海洋捕捞渔船应当按照海洋渔业捕捞许可证关于作业类型、场所、时限、最小网具尺寸、渔具数量和捕捞限额的规定进行捕捞作业。
依指定依据办理
-/
def check_2a5e490a7b2b_18 : Rule := ⟨.basis, "海洋捕捞渔船", "按照海洋渔业捕捞许可证关于作业类型、场所、时限、最小网具尺寸、渔具数量和捕捞限额的规定", "进行捕捞作业"⟩
theorem rule_2a5e490a7b2b_18 (e : Evidence) :
    review check_2a5e490a7b2b_18 e = .complete ↔ fulfilled check_2a5e490a7b2b_18 e :=
  complete_iff check_2a5e490a7b2b_18 e
example : tests check_2a5e490a7b2b_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第二十五条（节选）　市、县（市）区人民政府农业农村主管部门应当会同生态环境、自然资源、林业草原主管部门对还田利用、规模化养殖农用地进行重点监测，
会同办理
-/
def check_52fbd9d273eb_25 : Rule := ⟨.joint, "市、县（市）区人民政府农业农村主管部门", "会同生态环境、自然资源、林业草原主管部门", "对还田利用、规模化养殖农用地进行重点监测"⟩
theorem rule_52fbd9d273eb_25 (e : Evidence) :
    review check_52fbd9d273eb_25 e = .complete ↔ fulfilled check_52fbd9d273eb_25 e :=
  complete_iff check_52fbd9d273eb_25 e
example : tests check_52fbd9d273eb_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
