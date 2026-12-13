import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第九条（节选）　地方立法所需经费，应当列入本级财政预算。
正向行为及其限定核对
-/
def check_50e926db5f3d_9 : Rule :=
  ⟨"地方立法所需经费，", .duty, none, "列入", "本级财政预算"⟩
theorem rule_50e926db5f3d_9 (e : Evidence) :
    review check_50e926db5f3d_9 e = .fulfilled ∨ review check_50e926db5f3d_9 e = .exercised ∨
      review check_50e926db5f3d_9 e = .prohibited ↔ occurred check_50e926db5f3d_9 e :=
  event_iff check_50e926db5f3d_9 e
example : tests check_50e926db5f3d_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第三十二条（节选）　从事装饰装修、广告制作、物流服务、再生资源回收以及车辆修理、清洗等各类经营者，应当采取有效措施防止路面污损、污水外流或者废弃物抛洒滴漏，
正向行为及其限定核对
-/
def check_c6fdfacb15a4_32 : Rule :=
  ⟨"从事装饰装修、广告制作、物流服务、再生资源回收以及车辆修理、清洗等各类经营者，", .duty, none, "采取", "有效措施防止路面污损、污水外流或者废弃物抛洒滴漏"⟩
theorem rule_c6fdfacb15a4_32 (e : Evidence) :
    review check_c6fdfacb15a4_32 e = .fulfilled ∨ review check_c6fdfacb15a4_32 e = .exercised ∨
      review check_c6fdfacb15a4_32 e = .prohibited ↔ occurred check_c6fdfacb15a4_32 e :=
  event_iff check_c6fdfacb15a4_32 e
example : tests check_c6fdfacb15a4_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第二十条（节选）　提供餐饮服务的民宿应当安装油烟净化设施并保持正常使用，
正向行为及其限定核对
-/
def check_1a0c1522651b_20 : Rule :=
  ⟨"提供餐饮服务的民宿", .duty, none, "安装", "油烟净化设施并保持正常使用"⟩
theorem rule_1a0c1522651b_20 (e : Evidence) :
    review check_1a0c1522651b_20 e = .fulfilled ∨ review check_1a0c1522651b_20 e = .exercised ∨
      review check_1a0c1522651b_20 e = .prohibited ↔ occurred check_1a0c1522651b_20 e :=
  event_iff check_1a0c1522651b_20 e
example : tests check_1a0c1522651b_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第十四条（节选）　生态公益林的建设应当符合生态环境保护要求，
正向行为及其限定核对
-/
def check_f5e18b26812c_14 : Rule :=
  ⟨"生态公益林的建设", .duty, none, "符合", "生态环境保护要求"⟩
theorem rule_f5e18b26812c_14 (e : Evidence) :
    review check_f5e18b26812c_14 e = .fulfilled ∨ review check_f5e18b26812c_14 e = .exercised ∨
      review check_f5e18b26812c_14 e = .prohibited ↔ occurred check_f5e18b26812c_14 e :=
  event_iff check_f5e18b26812c_14 e
example : tests check_f5e18b26812c_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第二十六条（节选）　聘用的生态公益林管护人员必须具有当地（村、居）户口，
正向行为及其限定核对
-/
def check_f5e18b26812c_26 : Rule :=
  ⟨"聘用的生态公益林管护人员", .duty, none, "具有", "当地（村、居）户口"⟩
theorem rule_f5e18b26812c_26 (e : Evidence) :
    review check_f5e18b26812c_26 e = .fulfilled ∨ review check_f5e18b26812c_26 e = .exercised ∨
      review check_f5e18b26812c_26 e = .prohibited ↔ occurred check_f5e18b26812c_26 e :=
  event_iff check_f5e18b26812c_26 e
example : tests check_f5e18b26812c_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第三十四条（节选）　在雅鲁藏布江流域新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行环境影响评价，
正向行为及其限定核对
-/
def check_bca12989c8dc_34 : Rule :=
  ⟨"在雅鲁藏布江流域新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，", .duty, (some "依法"), "进行", "环境影响评价"⟩
theorem rule_bca12989c8dc_34 (e : Evidence) :
    review check_bca12989c8dc_34 e = .fulfilled ∨ review check_bca12989c8dc_34 e = .exercised ∨
      review check_bca12989c8dc_34 e = .prohibited ↔ occurred check_bca12989c8dc_34 e :=
  event_iff check_bca12989c8dc_34 e
example : tests check_bca12989c8dc_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
