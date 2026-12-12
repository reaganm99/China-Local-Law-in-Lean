import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文
第三条　自治州立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策和新发展理念，保障在法治轨道上推进经济社会事业高质量发展；
（二）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（三）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义，体现人民的意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（四）从当地实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（五）倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本行政区域治理体系和治理能力现代化中的重要作用。
分项义务 · 「自治州立法应当遵循下列原则：」
-/
def check_210033aa5c82_3 := review .obligation 6
theorem rule_210033aa5c82_3 (xs : List Item) :
    check_210033aa5c82_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_210033aa5c82_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_210033aa5c82_3 (List.replicate 6 .yes) = .clear := by decide
example : check_210033aa5c82_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_210033aa5c82_3 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
