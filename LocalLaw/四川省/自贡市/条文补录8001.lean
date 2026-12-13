import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第四十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_336cf44b95eb_46 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_336cf44b95eb_46 (e : Evidence) :
    review check_336cf44b95eb_46 e = branch check_336cf44b95eb_46 ↔ matched check_336cf44b95eb_46 e :=
  branch_iff check_336cf44b95eb_46 e
example : tests check_336cf44b95eb_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第二十八条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_fc82d0858a7d_28 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_fc82d0858a7d_28 (e : Evidence) :
    review check_fc82d0858a7d_28 e = branch check_fc82d0858a7d_28 ↔ matched check_fc82d0858a7d_28 e :=
  branch_iff check_fc82d0858a7d_28 e
example : tests check_fc82d0858a7d_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第二十二条（节选）　违反本条例规定的行为，法律法规已有规定的，适用其规定。
另有规定援引核对
-/
def check_a80637c54d00_22 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_a80637c54d00_22 (e : Evidence) :
    review check_a80637c54d00_22 e = branch check_a80637c54d00_22 ↔ matched check_a80637c54d00_22 e :=
  branch_iff check_a80637c54d00_22 e
example : tests check_a80637c54d00_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
