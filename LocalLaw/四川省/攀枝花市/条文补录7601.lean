import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第十二条（节选）　在工业生产活动中排放噪声的企业事业单位和其他生产经营者，应当加强固定设备、运输工具、货物装卸等噪声源管理，
正向行为及其限定核对
-/
def check_c131f019448e_12 : Rule :=
  ⟨"在工业生产活动中排放噪声的企业事业单位和其他生产经营者，", .duty, none, "加强", "固定设备、运输工具、货物装卸等噪声源管理"⟩
theorem rule_c131f019448e_12 (e : Evidence) :
    review check_c131f019448e_12 e = .fulfilled ∨ review check_c131f019448e_12 e = .exercised ∨
      review check_c131f019448e_12 e = .prohibited ↔ occurred check_c131f019448e_12 e :=
  event_iff check_c131f019448e_12 e
example : tests check_c131f019448e_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第五十一条（节选）　地方性法规草案与本市其他有效地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_9f0735402250_51 : Rule :=
  ⟨"地方性法规草案与本市其他有效地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_9f0735402250_51 (e : Evidence) :
    review check_9f0735402250_51 e = .fulfilled ∨ review check_9f0735402250_51 e = .exercised ∨
      review check_9f0735402250_51 e = .prohibited ↔ occurred check_9f0735402250_51 e :=
  event_iff check_9f0735402250_51 e
example : tests check_9f0735402250_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第十四条（节选）　在城市道路上行驶的各种车辆，应当保持车容整洁。
正向行为及其限定核对
-/
def check_f6dbdcda5567_14 : Rule :=
  ⟨"在城市道路上行驶的各种车辆，", .duty, none, "保持", "车容整洁"⟩
theorem rule_f6dbdcda5567_14 (e : Evidence) :
    review check_f6dbdcda5567_14 e = .fulfilled ∨ review check_f6dbdcda5567_14 e = .exercised ∨
      review check_f6dbdcda5567_14 e = .prohibited ↔ occurred check_f6dbdcda5567_14 e :=
  event_iff check_f6dbdcda5567_14 e
example : tests check_f6dbdcda5567_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第三十一条（节选）　从事城市生活垃圾经营性清扫、收集、运输、处置服务的单位，应当依法取得相应的经营服务许可证。
正向行为及其限定核对
-/
def check_f6dbdcda5567_31 : Rule :=
  ⟨"从事城市生活垃圾经营性清扫、收集、运输、处置服务的单位，", .duty, (some "依法"), "取得", "相应的经营服务许可证"⟩
theorem rule_f6dbdcda5567_31 (e : Evidence) :
    review check_f6dbdcda5567_31 e = .fulfilled ∨ review check_f6dbdcda5567_31 e = .exercised ∨
      review check_f6dbdcda5567_31 e = .prohibited ↔ occurred check_f6dbdcda5567_31 e :=
  event_iff check_f6dbdcda5567_31 e
example : tests check_f6dbdcda5567_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第十三条（节选）　城市主干道行道树应当采用胸径不小于十厘米的树木。
正向行为及其限定核对
-/
def check_7d6264079e64_13 : Rule :=
  ⟨"城市主干道行道树", .duty, none, "采用", "胸径不小于十厘米的树木"⟩
theorem rule_7d6264079e64_13 (e : Evidence) :
    review check_7d6264079e64_13 e = .fulfilled ∨ review check_7d6264079e64_13 e = .exercised ∨
      review check_7d6264079e64_13 e = .prohibited ↔ occurred check_7d6264079e64_13 e :=
  event_iff check_7d6264079e64_13 e
example : tests check_7d6264079e64_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
