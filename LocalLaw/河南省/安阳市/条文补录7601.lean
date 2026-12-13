import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第四十二条（节选）　河道整治与建设应当服从流域综合规划和防洪规划，
正向行为及其限定核对
-/
def check_47cf90c40795_42 : Rule :=
  ⟨"河道整治与建设", .duty, none, "服从", "流域综合规划和防洪规划"⟩
theorem rule_47cf90c40795_42 (e : Evidence) :
    review check_47cf90c40795_42 e = .fulfilled ∨ review check_47cf90c40795_42 e = .exercised ∨
      review check_47cf90c40795_42 e = .prohibited ↔ occurred check_47cf90c40795_42 e :=
  event_iff check_47cf90c40795_42 e
example : tests check_47cf90c40795_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第四十六条（节选）　市、县人民政府和海河水利委员会及其所属管理机构应当加强对卫河上桥梁建设的规划布局，
正向行为及其限定核对
-/
def check_47cf90c40795_46 : Rule :=
  ⟨"市、县人民政府和海河水利委员会及其所属管理机构", .duty, none, "加强", "对卫河上桥梁建设的规划布局"⟩
theorem rule_47cf90c40795_46 (e : Evidence) :
    review check_47cf90c40795_46 e = .fulfilled ∨ review check_47cf90c40795_46 e = .exercised ∨
      review check_47cf90c40795_46 e = .prohibited ↔ occurred check_47cf90c40795_46 e :=
  event_iff check_47cf90c40795_46 e
example : tests check_47cf90c40795_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第二十六条（节选）　城市照明灯光、景观灯光的设置应当符合城市容貌标准要求，
正向行为及其限定核对
-/
def check_9c84fe52b9f0_26 : Rule :=
  ⟨"城市照明灯光、景观灯光的设置", .duty, none, "符合", "城市容貌标准要求"⟩
theorem rule_9c84fe52b9f0_26 (e : Evidence) :
    review check_9c84fe52b9f0_26 e = .fulfilled ∨ review check_9c84fe52b9f0_26 e = .exercised ∨
      review check_9c84fe52b9f0_26 e = .prohibited ↔ occurred check_9c84fe52b9f0_26 e :=
  event_iff check_9c84fe52b9f0_26 e
example : tests check_9c84fe52b9f0_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第三十七条（节选）　在城市道路上运输垃圾或者渣土、灰浆、粪便、泔水等散装、流体物料的车辆，应当采取密闭、包扎、覆盖等措施防止垃圾或者物料散落、飞扬、泄露，
正向行为及其限定核对
-/
def check_9c84fe52b9f0_37 : Rule :=
  ⟨"在城市道路上运输垃圾或者渣土、灰浆、粪便、泔水等散装、流体物料的车辆，", .duty, none, "采取", "密闭、包扎、覆盖等措施防止垃圾或者物料散落、飞扬、泄露"⟩
theorem rule_9c84fe52b9f0_37 (e : Evidence) :
    review check_9c84fe52b9f0_37 e = .fulfilled ∨ review check_9c84fe52b9f0_37 e = .exercised ∨
      review check_9c84fe52b9f0_37 e = .prohibited ↔ occurred check_9c84fe52b9f0_37 e :=
  event_iff check_9c84fe52b9f0_37 e
example : tests check_9c84fe52b9f0_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第二十七条（节选）　实施历史文化保护传承项目更新的，应当保持古城格局和街巷肌理，
正向行为及其限定核对
-/
def check_5c2b80da91fe_27 : Rule :=
  ⟨"实施历史文化保护传承项目更新的，", .duty, none, "保持", "古城格局和街巷肌理"⟩
theorem rule_5c2b80da91fe_27 (e : Evidence) :
    review check_5c2b80da91fe_27 e = .fulfilled ∨ review check_5c2b80da91fe_27 e = .exercised ∨
      review check_5c2b80da91fe_27 e = .prohibited ↔ occurred check_5c2b80da91fe_27 e :=
  event_iff check_5c2b80da91fe_27 e
example : tests check_5c2b80da91fe_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第三十四条（节选）　政务服务管理部门、政务服务有关部门应当优化政企服务模式，
正向行为及其限定核对
-/
def check_d835a1b409e5_34 : Rule :=
  ⟨"政务服务管理部门、政务服务有关部门", .duty, none, "优化", "政企服务模式"⟩
theorem rule_d835a1b409e5_34 (e : Evidence) :
    review check_d835a1b409e5_34 e = .fulfilled ∨ review check_d835a1b409e5_34 e = .exercised ∨
      review check_d835a1b409e5_34 e = .prohibited ↔ occurred check_d835a1b409e5_34 e :=
  event_iff check_d835a1b409e5_34 e
example : tests check_d835a1b409e5_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第三十五条（节选）　政务服务大厅应当实行前台综合受理、后台分类审批、统一窗口出件的一窗通办服务模式。
正向行为及其限定核对
-/
def check_d835a1b409e5_35 : Rule :=
  ⟨"政务服务大厅", .duty, none, "实行", "前台综合受理、后台分类审批、统一窗口出件的一窗通办服务模式"⟩
theorem rule_d835a1b409e5_35 (e : Evidence) :
    review check_d835a1b409e5_35 e = .fulfilled ∨ review check_d835a1b409e5_35 e = .exercised ∨
      review check_d835a1b409e5_35 e = .prohibited ↔ occurred check_d835a1b409e5_35 e :=
  event_iff check_d835a1b409e5_35 e
example : tests check_d835a1b409e5_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第十六条（节选）　在红旗渠保护范围和建设控制地带内不得建设污染红旗渠及其环境的设施，
禁止行为与对象同案核对
-/
def check_b7491f1d1ecf_16 : Rule :=
  ⟨"在红旗渠保护范围和建设控制地带内", .ban, none, "建设", "污染红旗渠及其环境的设施"⟩
theorem rule_b7491f1d1ecf_16 (e : Evidence) :
    review check_b7491f1d1ecf_16 e = .fulfilled ∨ review check_b7491f1d1ecf_16 e = .exercised ∨
      review check_b7491f1d1ecf_16 e = .prohibited ↔ occurred check_b7491f1d1ecf_16 e :=
  event_iff check_b7491f1d1ecf_16 e
example : tests check_b7491f1d1ecf_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第七条（节选）　编制或者修改国土空间总体规划、详细规划以及道路、绿地、水系、排水防涝等相关专项规划，应当贯彻海绵城市建设理念，
正向行为及其限定核对
-/
def check_91f45789c93e_7 : Rule :=
  ⟨"编制或者修改国土空间总体规划、详细规划以及道路、绿地、水系、排水防涝等相关专项规划，", .duty, none, "贯彻", "海绵城市建设理念"⟩
theorem rule_91f45789c93e_7 (e : Evidence) :
    review check_91f45789c93e_7 e = .fulfilled ∨ review check_91f45789c93e_7 e = .exercised ∨
      review check_91f45789c93e_7 e = .prohibited ↔ occurred check_91f45789c93e_7 e :=
  event_iff check_91f45789c93e_7 e
example : tests check_91f45789c93e_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第十一条（节选）　新建居民住宅配套建设的管道燃气设施应当安装燃气安全保护装置。
正向行为及其限定核对
-/
def check_d80167cab51c_11 : Rule :=
  ⟨"新建居民住宅配套建设的管道燃气设施", .duty, none, "安装", "燃气安全保护装置"⟩
theorem rule_d80167cab51c_11 (e : Evidence) :
    review check_d80167cab51c_11 e = .fulfilled ∨ review check_d80167cab51c_11 e = .exercised ∨
      review check_d80167cab51c_11 e = .prohibited ↔ occurred check_d80167cab51c_11 e :=
  event_iff check_d80167cab51c_11 e
example : tests check_d80167cab51c_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
