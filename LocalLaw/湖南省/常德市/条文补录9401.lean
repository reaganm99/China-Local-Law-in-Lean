import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第二十四条（节选）　常德经济技术开发区、常德高新技术产业开发区、柳叶湖旅游度假区、西湖管理区、西洞庭管理区管理委员会和桃花源风景名胜区管理局，依照本条例相关规定做好本行政区域内文明行为促进工作。
按明文援引核对办理
-/
def check_4abf8979d4ce_24 : Rule :=
  ⟨"常德经济技术开发区、常德高新技术产业开发区、柳叶湖旅游度假区、西湖管理区、西洞庭管理区管理委员会和桃花源风景名胜区管理局，", "依照", "本条例相关规定", "做好本行政区域内文明行为促进工作", .direct⟩
theorem rule_4abf8979d4ce_24 (e : Evidence) :
    review check_4abf8979d4ce_24 e = success check_4abf8979d4ce_24.mode ↔
    e.scope check_4abf8979d4ce_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4abf8979d4ce_24.authority = .yes ∧ e.version check_4abf8979d4ce_24.authority = .yes ∧
    route check_4abf8979d4ce_24 e = .yes ∧ e.performed check_4abf8979d4ce_24.act = .yes ∧
    e.conformity check_4abf8979d4ce_24.authority check_4abf8979d4ce_24.act = .yes :=
  success_iff check_4abf8979d4ce_24 e
example : tests check_4abf8979d4ce_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第三十四条（节选）　常德经济技术开发区、常德高新技术产业开发区、柳叶湖旅游度假区、西湖管理区、西洞庭管理区的管理委员会和桃花源风景名胜区管理局，依照本条例相关规定做好辖区内生活垃圾管理工作。
按明文援引核对办理
-/
def check_b9067eec8956_34 : Rule :=
  ⟨"常德经济技术开发区、常德高新技术产业开发区、柳叶湖旅游度假区、西湖管理区、西洞庭管理区的管理委员会和桃花源风景名胜区管理局，", "依照", "本条例相关规定", "做好辖区内生活垃圾管理工作", .direct⟩
theorem rule_b9067eec8956_34 (e : Evidence) :
    review check_b9067eec8956_34 e = success check_b9067eec8956_34.mode ↔
    e.scope check_b9067eec8956_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b9067eec8956_34.authority = .yes ∧ e.version check_b9067eec8956_34.authority = .yes ∧
    route check_b9067eec8956_34 e = .yes ∧ e.performed check_b9067eec8956_34.act = .yes ∧
    e.conformity check_b9067eec8956_34.authority check_b9067eec8956_34.act = .yes :=
  success_iff check_b9067eec8956_34 e
example : tests check_b9067eec8956_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文节选
第二十二条（节选）　本市范围内国家湿地公园的保护和管理，参照本条例第三至五条、第七至九条、第十二至十九条的有关规定执行。
按参照援引核对办理
-/
def check_721238442bfd_22 : Rule :=
  ⟨"本市范围内国家湿地公园的保护和管理，", "参照", "本条例第三至五条、第七至九条、第十二至十九条的有关规定", "执行", .analogous⟩
theorem rule_721238442bfd_22 (e : Evidence) :
    review check_721238442bfd_22 e = success check_721238442bfd_22.mode ↔
    e.scope check_721238442bfd_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_721238442bfd_22.authority = .yes ∧ e.version check_721238442bfd_22.authority = .yes ∧
    route check_721238442bfd_22 e = .yes ∧ e.performed check_721238442bfd_22.act = .yes ∧
    e.conformity check_721238442bfd_22.authority check_721238442bfd_22.act = .yes :=
  success_iff check_721238442bfd_22 e
example : tests check_721238442bfd_22 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
