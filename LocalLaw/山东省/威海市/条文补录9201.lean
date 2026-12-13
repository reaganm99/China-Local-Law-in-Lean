import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第四十四条（节选）　（五）道路停车泊位，是指在城市道路上施划的，供机动车临时停放的区域。
分项释义同一对象核对
-/
def check_b1f0c753829c_44 : Rule :=
  ⟨"道路停车泊位", "在城市道路上施划的，供机动车临时停放", "区域", none⟩
theorem rule_b1f0c753829c_44 (e : Evidence) :
    positive (review check_b1f0c753829c_44 e) ↔ confirmed check_b1f0c753829c_44 e :=
  positive_iff check_b1f0c753829c_44 e
example : tests check_b1f0c753829c_44 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第四十条（节选）　（二）车用气瓶，是指固定在机动车上盛装机动车燃料（如天然气、氢气、液化石油气、液化二甲醚等）的气瓶。
分项释义同一对象核对
-/
def check_1dd54055c470_40 : Rule :=
  ⟨"车用气瓶", "固定在机动车上盛装机动车燃料（如天然气、氢气、液化石油气、液化二甲醚等）", "气瓶", none⟩
theorem rule_1dd54055c470_40 (e : Evidence) :
    positive (review check_1dd54055c470_40 e) ↔ confirmed check_1dd54055c470_40 e :=
  positive_iff check_1dd54055c470_40 e
example : tests check_1dd54055c470_40 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第八十六条（节选）　（五）一刻钟社区生活圈，是指在十五分钟步行可达范围内，配备生活所需的基本服务功能与公共活动空间，形成安全、友好、舒适、便捷的社会基本生活平台。
分项释义同一对象核对
-/
def check_a351da003a05_86 : Rule :=
  ⟨"一刻钟社区生活圈", "在十五分钟步行可达范围内，配备生活所需的基本服务功能与公共活动空间，形成安全、友好、舒适、便捷", "社会基本生活平台", none⟩
theorem rule_a351da003a05_86 (e : Evidence) :
    positive (review check_a351da003a05_86 e) ↔ confirmed check_a351da003a05_86 e :=
  positive_iff check_a351da003a05_86 e
example : tests check_a351da003a05_86 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
