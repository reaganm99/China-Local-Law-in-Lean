import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第二十二条（节选）　下列不文明行为列入重点治理内容：（一）行人闯红灯、乱穿道路、不走人行道；（二）驾驶自行车、电瓶车、摩托车、三轮车随意变道、逆向行驶、乱穿道路、闯红灯；（三）出租车驾驶人接打电话、用对讲机聊天、吸烟、吃东西、随意停靠拉客妨碍其他车辆通行；（四）驾驶机动车未按规定避让行人；（五）乱扔垃圾、乱倒脏水，随地吐痰、随处便溺；（六）携带宠物进入禁止的公共场所，遛放宠物不拴绳、粪便不立即清理；（七）在居民住宅楼道内堆放及悬挂杂物、在居住区绿地内种菜等侵占公共空间；（八）在市区噪声敏感建筑物集中区域内违反规定，产生干扰周围生活环境的过大音量；（九）违规喷涂、张贴、发放小广告、宣传单；（十）在禁止吸烟的场所吸烟或者携带正在燃烧的烟草制品。
列举事项的分项归属
-/
def check_54c40e0d3ebe_22 : Rule :=
  ⟨"下列不文明行为列入重点治理内容：", .candidate, ["行人闯红灯、乱穿道路、不走人行道", "驾驶自行车、电瓶车、摩托车、三轮车随意变道、逆向行驶、乱穿道路、闯红灯", "出租车驾驶人接打电话、用对讲机聊天、吸烟、吃东西、随意停靠拉客妨碍其他车辆通行", "驾驶机动车未按规定避让行人", "乱扔垃圾、乱倒脏水，随地吐痰、随处便溺", "携带宠物进入禁止的公共场所，遛放宠物不拴绳、粪便不立即清理", "在居民住宅楼道内堆放及悬挂杂物、在居住区绿地内种菜等侵占公共空间", "在市区噪声敏感建筑物集中区域内违反规定，产生干扰周围生活环境的过大音量", "违规喷涂、张贴、发放小广告、宣传单", "在禁止吸烟的场所吸烟或者携带正在燃烧的烟草制品"]⟩
theorem rule_54c40e0d3ebe_22 (e : Evidence) :
    confirmed check_54c40e0d3ebe_22 e = true ↔ e.sameCase = true ∧ e.common check_54c40e0d3ebe_22.head = .yes ∧
      (∃ s ∈ check_54c40e0d3ebe_22.items, matched check_54c40e0d3ebe_22 e s = true) ∧
      (requiresAll check_54c40e0d3ebe_22.mode = true → ∀ s ∈ check_54c40e0d3ebe_22.items, accounted check_54c40e0d3ebe_22 e s = true) :=
  confirmed_iff check_54c40e0d3ebe_22 e
set_option maxRecDepth 4096 in
example : tests check_54c40e0d3ebe_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
