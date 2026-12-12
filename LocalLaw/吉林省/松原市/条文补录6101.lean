import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第十二条（节选）　市、县（市、区）人民政府、乡(镇)人民政府应当加强农村人居环境治理基础设施建设，具体包括：（一）生活饮用水、燃气、供热、排水设施；（二）公共厕所和生活垃圾、建筑垃圾、污水处理设施；
列举前两项归类核对
-/
def check_9ba7285563b9_12 : Rule :=
  ⟨"市、县（市、区）人民政府、乡(镇)人民政府应当加强农村人居环境治理基础设施建设，具体包括", .member, "生活饮用水、燃气、供热、排水设施", "公共厕所和生活垃圾、建筑垃圾、污水处理设施"⟩
theorem rule_9ba7285563b9_12 (e : Evidence) (i : Position) :
    review check_9ba7285563b9_12 e i = .listed ↔
    e.applies check_9ba7285563b9_12 i (words check_9ba7285563b9_12 i) = .yes ∧
    e.fact check_9ba7285563b9_12 i (words check_9ba7285563b9_12 i) = .yes :=
  positive_iff check_9ba7285563b9_12 e i
example : tests check_9ba7285563b9_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第四十条（节选）　任何单位和个人不得有影响村容村貌及基础设施的下列行为：（一）随处便溺、乱扔杂物；（二）随处张贴和喷涂广告；
列举前两项禁止核对
-/
def check_9ba7285563b9_40 : Rule :=
  ⟨"任何单位和个人不得有影响村容村貌及基础设施的下列行为", .ban, "随处便溺、乱扔杂物", "随处张贴和喷涂广告"⟩
theorem rule_9ba7285563b9_40 (e : Evidence) (i : Position) :
    review check_9ba7285563b9_40 e i = .prohibited ↔
    e.applies check_9ba7285563b9_40 i (words check_9ba7285563b9_40 i) = .yes ∧
    e.fact check_9ba7285563b9_40 i (words check_9ba7285563b9_40 i) = .yes :=
  positive_iff check_9ba7285563b9_40 e i
example : tests check_9ba7285563b9_40 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第十七条（节选）　施工单位应当重点履行好海绵城市建设工程下列责任：（一）严格按图施工，落实场地竖向要求，确保雨水收水汇水连续顺畅，不得擅自去除、降低或者削减设计图纸中相关海绵城市设施的具体功能、标准和内容；（二）确保工程所需建筑材料、建筑构配件和设备采购质量，并按程序进行检验和抽样送检；
列举前两项分别核对
-/
def check_cf90b48eede3_17 : Rule :=
  ⟨"施工单位应当重点履行好海绵城市建设工程下列责任", .must, "严格按图施工，落实场地竖向要求，确保雨水收水汇水连续顺畅，不得擅自去除、降低或者削减设计图纸中相关海绵城市设施的具体功能、标准和内容", "确保工程所需建筑材料、建筑构配件和设备采购质量，并按程序进行检验和抽样送检"⟩
theorem rule_cf90b48eede3_17 (e : Evidence) (i : Position) :
    review check_cf90b48eede3_17 e i = .fulfilled ↔
    e.applies check_cf90b48eede3_17 i (words check_cf90b48eede3_17 i) = .yes ∧
    e.fact check_cf90b48eede3_17 i (words check_cf90b48eede3_17 i) = .yes :=
  positive_iff check_cf90b48eede3_17 e i
example : tests check_cf90b48eede3_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第十八条（节选）　监理单位应当重点履行好海绵城市建设工程下列责任：（一）对海绵城市设施中的隐蔽工程，提高巡视频率，加强监理力度，确保按图施工；（二）加强对原材料的见证取样检测，保证进场原材料先检后用，检测不合格材料必须进行退场处理；
列举前两项分别核对
-/
def check_cf90b48eede3_18 : Rule :=
  ⟨"监理单位应当重点履行好海绵城市建设工程下列责任", .must, "对海绵城市设施中的隐蔽工程，提高巡视频率，加强监理力度，确保按图施工", "加强对原材料的见证取样检测，保证进场原材料先检后用，检测不合格材料必须进行退场处理"⟩
theorem rule_cf90b48eede3_18 (e : Evidence) (i : Position) :
    review check_cf90b48eede3_18 e i = .fulfilled ↔
    e.applies check_cf90b48eede3_18 i (words check_cf90b48eede3_18 i) = .yes ∧
    e.fact check_cf90b48eede3_18 i (words check_cf90b48eede3_18 i) = .yes :=
  positive_iff check_cf90b48eede3_18 e i
example : tests check_cf90b48eede3_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
