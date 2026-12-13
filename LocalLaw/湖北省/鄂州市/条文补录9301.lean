import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第二十三条（节选）　建筑垃圾应当根据下列不同的物料特性进行利用：（一）工程垃圾、拆除垃圾、装修垃圾优先资源化利用，用于生产再生骨料、砌块、墙体材料、道路材料等产品；（二）工程渣土以及脱水干化后的工程泥浆，优先用于土方平衡、堆山造景、矿坑修复、环境治理、砖瓦制品生产以及回填等。
按项核对办理要求
-/
def check_e953b6735b21_23 : Rule :=
  ⟨"建筑垃圾应当根据下列不同的物料特性进行利用：", .duty, ["工程垃圾、拆除垃圾、装修垃圾优先资源化利用，用于生产再生骨料、砌块、墙体材料、道路材料等产品", "工程渣土以及脱水干化后的工程泥浆，优先用于土方平衡、堆山造景、矿坑修复、环境治理、砖瓦制品生产以及回填等"]⟩
theorem rule_e953b6735b21_23 (i : Nat) (e : Evidence) :
    review check_e953b6735b21_23 i e = positive check_e953b6735b21_23.mode ↔
    e.scope check_e953b6735b21_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e953b6735b21_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e953b6735b21_23 i e
example : tests check_e953b6735b21_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第十六条（节选）　鼓励和支持保护长港河的下列行为：（一）义务植树造林；（二）捡拾垃圾，净化环境；（三）保护古迹，爱护文物；（四）爱护护栏、标牌等公共设施；（五）捐赠、捐助资金和物品；（六）其他有利于保护长港河的志愿服务和社会公益行为。
按项核对政策支持
-/
def check_749cfb72197b_16 : Rule :=
  ⟨"鼓励和支持保护长港河的下列行为：", .support, ["义务植树造林", "捡拾垃圾，净化环境", "保护古迹，爱护文物", "爱护护栏、标牌等公共设施", "捐赠、捐助资金和物品", "其他有利于保护长港河的志愿服务和社会公益行为"]⟩
theorem rule_749cfb72197b_16 (i : Nat) (e : Evidence) :
    review check_749cfb72197b_16 i e = positive check_749cfb72197b_16.mode ↔
    e.scope check_749cfb72197b_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_749cfb72197b_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_749cfb72197b_16 i e
example : tests check_749cfb72197b_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第十三条（节选）　禁止在下列场所新建、改建、扩建产生油烟、异味、废气的餐饮服务项目：（一）居民住宅楼；（二）未配套设立专用烟道的商住综合楼；（三）商住综合楼内与居住层相邻的商业楼层；（四）法律、法规规定的其他场所。
按项核对明列禁止
-/
def check_641d34ee6e63_13 : Rule :=
  ⟨"禁止在下列场所新建、改建、扩建产生油烟、异味、废气的餐饮服务项目：", .ban, ["居民住宅楼", "未配套设立专用烟道的商住综合楼", "商住综合楼内与居住层相邻的商业楼层", "法律、法规规定的其他场所"]⟩
theorem rule_641d34ee6e63_13 (i : Nat) (e : Evidence) :
    review check_641d34ee6e63_13 i e = positive check_641d34ee6e63_13.mode ↔
    e.scope check_641d34ee6e63_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_641d34ee6e63_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_641d34ee6e63_13 i e
example : tests check_641d34ee6e63_13 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
