import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第九条（节选）　公民应当热爱祖国，自觉遵守下列规定：（一）拥护中国共产党的领导，拥护中国特色社会主义制度；（二）维护祖国的安全、荣誉和利益，不得背叛祖国、出卖国家利益；自觉抵制分裂、丑化祖国的行为；（三）维护平等团结互助和谐的社会主义民族关系；（四）升国旗、奏唱国歌时肃立行礼，不得嬉戏、喧闹等，不得侮辱国旗、国徽和国歌；（五）尊崇、学习英雄、烈士和劳动模范；（六）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_dfe6c882ef56_9 : Rule :=
  ⟨"公民应当热爱祖国，自觉遵守下列规定：", .duty, ["拥护中国共产党的领导，拥护中国特色社会主义制度", "维护祖国的安全、荣誉和利益，不得背叛祖国、出卖国家利益；自觉抵制分裂、丑化祖国的行为", "维护平等团结互助和谐的社会主义民族关系", "升国旗、奏唱国歌时肃立行礼，不得嬉戏、喧闹等，不得侮辱国旗、国徽和国歌", "尊崇、学习英雄、烈士和劳动模范", "法律、法规的其他规定"]⟩
theorem rule_dfe6c882ef56_9 (e : Evidence) :
    confirmed check_dfe6c882ef56_9 e = true ↔ e.sameCase = true ∧ e.common check_dfe6c882ef56_9.head = .yes ∧
      (∃ s ∈ check_dfe6c882ef56_9.items, matched check_dfe6c882ef56_9 e s = true) ∧
      (requiresAll check_dfe6c882ef56_9.mode = true → ∀ s ∈ check_dfe6c882ef56_9.items, accounted check_dfe6c882ef56_9 e s = true) :=
  confirmed_iff check_dfe6c882ef56_9 e
set_option maxRecDepth 4096 in
example : tests check_dfe6c882ef56_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第十一条（节选）　公民应当保护生态环境，自觉遵守下列规定：（一）不损坏园林、绿地；（二）减少生活垃圾产生，按照规定分类投放；（三）不非法采集受保护的野生植物；不非法挖掘、移植古树名木；（四）不得在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；（五）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_dfe6c882ef56_11 : Rule :=
  ⟨"公民应当保护生态环境，自觉遵守下列规定：", .duty, ["不损坏园林、绿地", "减少生活垃圾产生，按照规定分类投放", "不非法采集受保护的野生植物；不非法挖掘、移植古树名木", "不得在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质", "法律、法规的其他规定"]⟩
theorem rule_dfe6c882ef56_11 (e : Evidence) :
    confirmed check_dfe6c882ef56_11 e = true ↔ e.sameCase = true ∧ e.common check_dfe6c882ef56_11.head = .yes ∧
      (∃ s ∈ check_dfe6c882ef56_11.items, matched check_dfe6c882ef56_11 e s = true) ∧
      (requiresAll check_dfe6c882ef56_11.mode = true → ∀ s ∈ check_dfe6c882ef56_11.items, accounted check_dfe6c882ef56_11 e s = true) :=
  confirmed_iff check_dfe6c882ef56_11 e
set_option maxRecDepth 4096 in
example : tests check_dfe6c882ef56_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第十六条（节选）　公民应当参与文明乡村建设，自觉遵守下列规定：（一）不在公路上占道晒粮；（二）不随意丢弃农药及其包装、病死畜禽和垃圾；（三）法律、法规和村规民约的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_dfe6c882ef56_16 : Rule :=
  ⟨"公民应当参与文明乡村建设，自觉遵守下列规定：", .duty, ["不在公路上占道晒粮", "不随意丢弃农药及其包装、病死畜禽和垃圾", "法律、法规和村规民约的其他规定"]⟩
theorem rule_dfe6c882ef56_16 (e : Evidence) :
    confirmed check_dfe6c882ef56_16 e = true ↔ e.sameCase = true ∧ e.common check_dfe6c882ef56_16.head = .yes ∧
      (∃ s ∈ check_dfe6c882ef56_16.items, matched check_dfe6c882ef56_16 e s = true) ∧
      (requiresAll check_dfe6c882ef56_16.mode = true → ∀ s ∈ check_dfe6c882ef56_16.items, accounted check_dfe6c882ef56_16 e s = true) :=
  confirmed_iff check_dfe6c882ef56_16 e
set_option maxRecDepth 4096 in
example : tests check_dfe6c882ef56_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第十二条（节选）　电梯使用单位应当按照下列规定确定：（一）新安装未移交所有权人的，建设单位为电梯使用单位；（二）委托物业服务企业或者其他管理人管理的，受委托方为电梯使用单位；（三）自行管理的，所有权人或者所有权人确定的实际管理人为电梯使用单位；（四）以出租、出借等方式转移含有电梯的场所使用权的，可以约定使用权人为电梯使用单位；未约定或者约定不明的，出租、出借单位为电梯使用单位。
连续编号分项核对·列举事项的分项归属
-/
def check_15acfa3d6f96_12 : Rule :=
  ⟨"电梯使用单位应当按照下列规定确定：", .candidate, ["新安装未移交所有权人的，建设单位为电梯使用单位", "委托物业服务企业或者其他管理人管理的，受委托方为电梯使用单位", "自行管理的，所有权人或者所有权人确定的实际管理人为电梯使用单位", "以出租、出借等方式转移含有电梯的场所使用权的，可以约定使用权人为电梯使用单位；未约定或者约定不明的，出租、出借单位为电梯使用单位"]⟩
theorem rule_15acfa3d6f96_12 (e : Evidence) :
    confirmed check_15acfa3d6f96_12 e = true ↔ e.sameCase = true ∧ e.common check_15acfa3d6f96_12.head = .yes ∧
      (∃ s ∈ check_15acfa3d6f96_12.items, matched check_15acfa3d6f96_12 e s = true) ∧
      (requiresAll check_15acfa3d6f96_12.mode = true → ∀ s ∈ check_15acfa3d6f96_12.items, accounted check_15acfa3d6f96_12 e s = true) :=
  confirmed_iff check_15acfa3d6f96_12 e
set_option maxRecDepth 4096 in
example : tests check_15acfa3d6f96_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
