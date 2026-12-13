import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第二十条（节选）　城市建成区内以及城乡规划确定的建设用地范围内的裸露土地，应当进行绿化或者覆盖，其责任主体按照下列规定确定：（一）单位管理范围内的土地，由该单位负责，暂时不能开工的建设用地，由建设单位负责；（二）居住区内的土地由物业服务企业负责，没有物业服务企业的由其管理单位负责，没有管理单位的由街道办事处负责；（三）市政道路、公共绿地的土地，由行使管理职权的机构负责；（四）储备土地由土地储备管理机构负责；（五）其他区域内的土地由所在地乡镇人民政府、街道办事处负责。
按项核对办理要求
-/
def check_7c25b2964ba1_20 : Rule :=
  ⟨"城市建成区内以及城乡规划确定的建设用地范围内的裸露土地，应当进行绿化或者覆盖，其责任主体按照下列规定确定：", .duty, ["单位管理范围内的土地，由该单位负责，暂时不能开工的建设用地，由建设单位负责", "居住区内的土地由物业服务企业负责，没有物业服务企业的由其管理单位负责，没有管理单位的由街道办事处负责", "市政道路、公共绿地的土地，由行使管理职权的机构负责", "储备土地由土地储备管理机构负责", "其他区域内的土地由所在地乡镇人民政府、街道办事处负责"]⟩
theorem rule_7c25b2964ba1_20 (i : Nat) (e : Evidence) :
    review check_7c25b2964ba1_20 i e = positive check_7c25b2964ba1_20.mode ↔
    e.scope check_7c25b2964ba1_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c25b2964ba1_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c25b2964ba1_20 i e
example : tests check_7c25b2964ba1_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第七条（节选）　禁止在下列场所新建、改建、扩建产生油烟、异味、废气的餐饮服务项目：（一）居民住宅楼；（二）未配套设立专用烟道的商住综合楼；（三）商住综合楼内与居住层相邻的商业楼层。
按项核对明列禁止
-/
def check_de020c3de45f_7 : Rule :=
  ⟨"禁止在下列场所新建、改建、扩建产生油烟、异味、废气的餐饮服务项目：", .ban, ["居民住宅楼", "未配套设立专用烟道的商住综合楼", "商住综合楼内与居住层相邻的商业楼层"]⟩
theorem rule_de020c3de45f_7 (i : Nat) (e : Evidence) :
    review check_de020c3de45f_7 i e = positive check_de020c3de45f_7.mode ↔
    e.scope check_de020c3de45f_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de020c3de45f_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_de020c3de45f_7 i e
example : tests check_de020c3de45f_7 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
