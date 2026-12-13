import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第五条（节选）　一切被列为不可移动文物的苏州园林，对应由文物行政管理部门审查批准的有关事项，必须依照《中华人民共和国文物保护法》的规定执行。
按明文援引核对办理
-/
def check_86ca08137400_5 : Rule :=
  ⟨"一切被列为不可移动文物的苏州园林，对应由文物行政管理部门审查批准的有关事项，必须", "依照", "《中华人民共和国文物保护法》的规定", "执行", .direct⟩
theorem rule_86ca08137400_5 (e : Evidence) :
    review check_86ca08137400_5 e = success check_86ca08137400_5.mode ↔
    e.scope check_86ca08137400_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_86ca08137400_5.authority = .yes ∧ e.version check_86ca08137400_5.authority = .yes ∧
    route check_86ca08137400_5 e = .yes ∧ e.performed check_86ca08137400_5.act = .yes ∧
    e.conformity check_86ca08137400_5.authority check_86ca08137400_5.act = .yes :=
  success_iff check_86ca08137400_5 e
example : tests check_86ca08137400_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第五十九条（节选）　利用人工智能技术生成、合成的文本、图片、音频、视频、虚拟场景等信息，需要进行标识的，按照法律、法规和有关规定执行。
按明文援引核对办理
-/
def check_0bcad175eeac_59 : Rule :=
  ⟨"利用人工智能技术生成、合成的文本、图片、音频、视频、虚拟场景等信息，需要进行标识的，", "按照", "法律、法规和有关规定", "执行", .direct⟩
theorem rule_0bcad175eeac_59 (e : Evidence) :
    review check_0bcad175eeac_59 e = success check_0bcad175eeac_59.mode ↔
    e.scope check_0bcad175eeac_59.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0bcad175eeac_59.authority = .yes ∧ e.version check_0bcad175eeac_59.authority = .yes ∧
    route check_0bcad175eeac_59 e = .yes ∧ e.performed check_0bcad175eeac_59.act = .yes ∧
    e.conformity check_0bcad175eeac_59.authority check_0bcad175eeac_59.act = .yes :=
  success_iff check_0bcad175eeac_59 e
example : tests check_0bcad175eeac_59 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第二十六条（节选）　大型户外广告的设置应当征得城市管理行政主管部门同意后，按照有关规定办理审批手续。
按明文援引核对办理
-/
def check_de15729894bf_26 : Rule :=
  ⟨"大型户外广告的设置应当征得城市管理行政主管部门同意后，", "按照", "有关规定", "办理审批手续", .direct⟩
theorem rule_de15729894bf_26 (e : Evidence) :
    review check_de15729894bf_26 e = success check_de15729894bf_26.mode ↔
    e.scope check_de15729894bf_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_de15729894bf_26.authority = .yes ∧ e.version check_de15729894bf_26.authority = .yes ∧
    route check_de15729894bf_26 e = .yes ∧ e.performed check_de15729894bf_26.act = .yes ∧
    e.conformity check_de15729894bf_26.authority check_de15729894bf_26.act = .yes :=
  success_iff check_de15729894bf_26 e
example : tests check_de15729894bf_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第十四条（节选）　应当申领建筑工程施工许可证的房屋装修工程，依照《中华人民共和国建筑法》等有关法律、法规的规定办理。
按明文援引核对办理
-/
def check_5d58f81c4c83_14 : Rule :=
  ⟨"应当申领建筑工程施工许可证的房屋装修工程，", "依照", "《中华人民共和国建筑法》等有关法律、法规的规定", "办理", .direct⟩
theorem rule_5d58f81c4c83_14 (e : Evidence) :
    review check_5d58f81c4c83_14 e = success check_5d58f81c4c83_14.mode ↔
    e.scope check_5d58f81c4c83_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5d58f81c4c83_14.authority = .yes ∧ e.version check_5d58f81c4c83_14.authority = .yes ∧
    route check_5d58f81c4c83_14 e = .yes ∧ e.performed check_5d58f81c4c83_14.act = .yes ∧
    e.conformity check_5d58f81c4c83_14.authority check_5d58f81c4c83_14.act = .yes :=
  success_iff check_5d58f81c4c83_14 e
example : tests check_5d58f81c4c83_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第九条（节选）　保护区示意图由市人民政府依据本条例规定编制并向社会公布。
按明文援引核对办理
-/
def check_82c769c05924_9 : Rule :=
  ⟨"保护区示意图由市人民政府", "依据", "本条例规定", "编制并向社会公布", .direct⟩
theorem rule_82c769c05924_9 (e : Evidence) :
    review check_82c769c05924_9 e = success check_82c769c05924_9.mode ↔
    e.scope check_82c769c05924_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_82c769c05924_9.authority = .yes ∧ e.version check_82c769c05924_9.authority = .yes ∧
    route check_82c769c05924_9 e = .yes ∧ e.performed check_82c769c05924_9.act = .yes ∧
    e.conformity check_82c769c05924_9.authority check_82c769c05924_9.act = .yes :=
  success_iff check_82c769c05924_9 e
example : tests check_82c769c05924_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
