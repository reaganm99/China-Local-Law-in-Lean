import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第二十条（节选）　重点治理下列影响公共环境行为：（一）随地吐痰、大小便；（二）乱扔果皮、纸屑、烟头、饮料罐、塑料制品等垃圾；（三）不按照规定排放污水；（四）在建筑物、设施设备上擅自刻画、喷涂、张贴广告，在居民小区内擅自发放宣传品；（五）其他影响公共环境的行为。
列举事项的分项归属
-/
def check_4000e221409e_20 : Rule :=
  ⟨"重点治理下列影响公共环境行为：", .candidate, ["随地吐痰、大小便", "乱扔果皮、纸屑、烟头、饮料罐、塑料制品等垃圾", "不按照规定排放污水", "在建筑物、设施设备上擅自刻画、喷涂、张贴广告，在居民小区内擅自发放宣传品", "其他影响公共环境的行为"]⟩
theorem rule_4000e221409e_20 (e : Evidence) :
    confirmed check_4000e221409e_20 e = true ↔ e.sameCase = true ∧ e.common check_4000e221409e_20.head = .yes ∧
      (∃ s ∈ check_4000e221409e_20.items, matched check_4000e221409e_20 e s = true) ∧
      (requiresAll check_4000e221409e_20.mode = true → ∀ s ∈ check_4000e221409e_20.items, accounted check_4000e221409e_20 e s = true) :=
  confirmed_iff check_4000e221409e_20 e
set_option maxRecDepth 4096 in
example : tests check_4000e221409e_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第二十三条（节选）　重点治理下列不文明婚丧、祭祀行为：（一）一方或者双方未到法定婚龄，以夫妻名义共同生活；（二）借婚姻索取财物；（三）以办理婚庆、丧葬为由堵塞道路交通；（四）在城市道路、广场、公园、绿地、居民小区等公共场所搭设灵棚、停放遗体、摆放花圈挽幛、吹奏丧事鼓乐、抛撒纸钱、焚烧祭品；（五）在林地、风景区焚烧香火纸钱等丧葬、祭祀物品；（六）其他不文明婚丧、祭祀行为。
列举事项的分项归属
-/
def check_4000e221409e_23 : Rule :=
  ⟨"重点治理下列不文明婚丧、祭祀行为：", .candidate, ["一方或者双方未到法定婚龄，以夫妻名义共同生活", "借婚姻索取财物", "以办理婚庆、丧葬为由堵塞道路交通", "在城市道路、广场、公园、绿地、居民小区等公共场所搭设灵棚、停放遗体、摆放花圈挽幛、吹奏丧事鼓乐、抛撒纸钱、焚烧祭品", "在林地、风景区焚烧香火纸钱等丧葬、祭祀物品", "其他不文明婚丧、祭祀行为"]⟩
theorem rule_4000e221409e_23 (e : Evidence) :
    confirmed check_4000e221409e_23 e = true ↔ e.sameCase = true ∧ e.common check_4000e221409e_23.head = .yes ∧
      (∃ s ∈ check_4000e221409e_23.items, matched check_4000e221409e_23 e s = true) ∧
      (requiresAll check_4000e221409e_23.mode = true → ∀ s ∈ check_4000e221409e_23.items, accounted check_4000e221409e_23 e s = true) :=
  confirmed_iff check_4000e221409e_23 e
set_option maxRecDepth 4096 in
example : tests check_4000e221409e_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第二十四条（节选）　重点治理下列产生环境噪声污染行为：（一）在指定区域外，使用大音量音响、抽打陀螺、甩响鞭等方式进行娱乐、集会、健身等活动；（二）使用高音喇叭或者通过其他高噪声的方式进行商业促销活动；（三）工作日12时至14时30分和22时至次日8时期间以及法定休息日，在已竣工交付使用的小区或者住宅楼内进行装饰装修作业产生环境噪声污染，干扰他人正常生活；（四）其他产生环境噪声污染的行为。
列举事项的分项归属
-/
def check_4000e221409e_24 : Rule :=
  ⟨"重点治理下列产生环境噪声污染行为：", .candidate, ["在指定区域外，使用大音量音响、抽打陀螺、甩响鞭等方式进行娱乐、集会、健身等活动", "使用高音喇叭或者通过其他高噪声的方式进行商业促销活动", "工作日12时至14时30分和22时至次日8时期间以及法定休息日，在已竣工交付使用的小区或者住宅楼内进行装饰装修作业产生环境噪声污染，干扰他人正常生活", "其他产生环境噪声污染的行为"]⟩
theorem rule_4000e221409e_24 (e : Evidence) :
    confirmed check_4000e221409e_24 e = true ↔ e.sameCase = true ∧ e.common check_4000e221409e_24.head = .yes ∧
      (∃ s ∈ check_4000e221409e_24.items, matched check_4000e221409e_24 e s = true) ∧
      (requiresAll check_4000e221409e_24.mode = true → ∀ s ∈ check_4000e221409e_24.items, accounted check_4000e221409e_24 e s = true) :=
  confirmed_iff check_4000e221409e_24 e
set_option maxRecDepth 4096 in
example : tests check_4000e221409e_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第二十五条（节选）　重点治理下列不文明经营行为：（一）擅自占用城市道路、广场、桥梁、人行天桥、地下通道或者其他公共场所设摊经营、兜售物品；（二）在中小学校、幼儿园周围直线距离200米范围内开办网吧、电子游戏室、歌舞厅等娱乐场所和成年人性用品商店；（三）其他不文明经营行为。
列举事项的分项归属
-/
def check_4000e221409e_25 : Rule :=
  ⟨"重点治理下列不文明经营行为：", .candidate, ["擅自占用城市道路、广场、桥梁、人行天桥、地下通道或者其他公共场所设摊经营、兜售物品", "在中小学校、幼儿园周围直线距离200米范围内开办网吧、电子游戏室、歌舞厅等娱乐场所和成年人性用品商店", "其他不文明经营行为"]⟩
theorem rule_4000e221409e_25 (e : Evidence) :
    confirmed check_4000e221409e_25 e = true ↔ e.sameCase = true ∧ e.common check_4000e221409e_25.head = .yes ∧
      (∃ s ∈ check_4000e221409e_25.items, matched check_4000e221409e_25 e s = true) ∧
      (requiresAll check_4000e221409e_25.mode = true → ∀ s ∈ check_4000e221409e_25.items, accounted check_4000e221409e_25 e s = true) :=
  confirmed_iff check_4000e221409e_25 e
set_option maxRecDepth 4096 in
example : tests check_4000e221409e_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
