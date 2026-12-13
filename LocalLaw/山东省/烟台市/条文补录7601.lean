import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第十六条（节选）　在城市道路红线与建筑红线之间属于建设单位所有或者业主共有的开放式场地，确需设置停车设施的，应当符合城市交通管理和市容管理的相关规定，
正向行为及其限定核对
-/
def check_1bd7a1e7e2e0_16 : Rule :=
  ⟨"在城市道路红线与建筑红线之间属于建设单位所有或者业主共有的开放式场地，确需设置停车设施的，", .duty, none, "符合", "城市交通管理和市容管理的相关规定"⟩
theorem rule_1bd7a1e7e2e0_16 (e : Evidence) :
    review check_1bd7a1e7e2e0_16 e = .fulfilled ∨ review check_1bd7a1e7e2e0_16 e = .exercised ∨
      review check_1bd7a1e7e2e0_16 e = .prohibited ↔ occurred check_1bd7a1e7e2e0_16 e :=
  event_iff check_1bd7a1e7e2e0_16 e
example : tests check_1bd7a1e7e2e0_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第十二条（节选）　乡镇、街道综合文化站应当设置图书室或者阅览室，
正向行为及其限定核对
-/
def check_0c6c2b6f14c4_12 : Rule :=
  ⟨"乡镇、街道综合文化站", .duty, none, "设置", "图书室或者阅览室"⟩
theorem rule_0c6c2b6f14c4_12 (e : Evidence) :
    review check_0c6c2b6f14c4_12 e = .fulfilled ∨ review check_0c6c2b6f14c4_12 e = .exercised ∨
      review check_0c6c2b6f14c4_12 e = .prohibited ↔ occurred check_0c6c2b6f14c4_12 e :=
  event_iff check_0c6c2b6f14c4_12 e
example : tests check_0c6c2b6f14c4_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第三十条（节选）　市级公共图书馆应当建设功能齐全的少年儿童图书馆，
正向行为及其限定核对
-/
def check_0c6c2b6f14c4_30 : Rule :=
  ⟨"市级公共图书馆", .duty, none, "建设", "功能齐全的少年儿童图书馆"⟩
theorem rule_0c6c2b6f14c4_30 (e : Evidence) :
    review check_0c6c2b6f14c4_30 e = .fulfilled ∨ review check_0c6c2b6f14c4_30 e = .exercised ∨
      review check_0c6c2b6f14c4_30 e = .prohibited ↔ occurred check_0c6c2b6f14c4_30 e :=
  event_iff check_0c6c2b6f14c4_30 e
example : tests check_0c6c2b6f14c4_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第五条（节选）　制定地方性法规，应当符合本市的具体情况和实际需要，
正向行为及其限定核对
-/
def check_77fa3048e858_5 : Rule :=
  ⟨"制定地方性法规，", .duty, none, "符合", "本市的具体情况和实际需要"⟩
theorem rule_77fa3048e858_5 (e : Evidence) :
    review check_77fa3048e858_5 e = .fulfilled ∨ review check_77fa3048e858_5 e = .exercised ∨
      review check_77fa3048e858_5 e = .prohibited ↔ occurred check_77fa3048e858_5 e :=
  event_iff check_77fa3048e858_5 e
example : tests check_77fa3048e858_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第六条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_77fa3048e858_6 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_77fa3048e858_6 (e : Evidence) :
    review check_77fa3048e858_6 e = .fulfilled ∨ review check_77fa3048e858_6 e = .exercised ∨
      review check_77fa3048e858_6 e = .prohibited ↔ occurred check_77fa3048e858_6 e :=
  event_iff check_77fa3048e858_6 e
example : tests check_77fa3048e858_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第四十九条（节选）　起草地方性法规草案应当进行深入的调查研究，
正向行为及其限定核对
-/
def check_77fa3048e858_49 : Rule :=
  ⟨"起草地方性法规草案", .duty, none, "进行", "深入的调查研究"⟩
theorem rule_77fa3048e858_49 (e : Evidence) :
    review check_77fa3048e858_49 e = .fulfilled ∨ review check_77fa3048e858_49 e = .exercised ∨
      review check_77fa3048e858_49 e = .prohibited ↔ occurred check_77fa3048e858_49 e :=
  event_iff check_77fa3048e858_49 e
example : tests check_77fa3048e858_49 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第五十二条（节选）　地方性法规案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_77fa3048e858_52 : Rule :=
  ⟨"地方性法规案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_77fa3048e858_52 (e : Evidence) :
    review check_77fa3048e858_52 e = .fulfilled ∨ review check_77fa3048e858_52 e = .exercised ∨
      review check_77fa3048e858_52 e = .prohibited ↔ occurred check_77fa3048e858_52 e :=
  event_iff check_77fa3048e858_52 e
example : tests check_77fa3048e858_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第十九条（节选）　供水单位应当取得城市供水特许经营权，
正向行为及其限定核对
-/
def check_331ac3496683_19 : Rule :=
  ⟨"供水单位", .duty, none, "取得", "城市供水特许经营权"⟩
theorem rule_331ac3496683_19 (e : Evidence) :
    review check_331ac3496683_19 e = .fulfilled ∨ review check_331ac3496683_19 e = .exercised ∨
      review check_331ac3496683_19 e = .prohibited ↔ occurred check_331ac3496683_19 e :=
  event_iff check_331ac3496683_19 e
example : tests check_331ac3496683_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第二十条（节选）　紧急情况下，乡镇人民政府、街道办事处应当协助房屋使用安全责任人或者相关责任人委托鉴定。
正向行为及其限定核对
-/
def check_07aa9b60418a_20 : Rule :=
  ⟨"紧急情况下，乡镇人民政府、街道办事处", .duty, none, "协助", "房屋使用安全责任人或者相关责任人委托鉴定"⟩
theorem rule_07aa9b60418a_20 (e : Evidence) :
    review check_07aa9b60418a_20 e = .fulfilled ∨ review check_07aa9b60418a_20 e = .exercised ∨
      review check_07aa9b60418a_20 e = .prohibited ↔ occurred check_07aa9b60418a_20 e :=
  event_iff check_07aa9b60418a_20 e
example : tests check_07aa9b60418a_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第三十四条（节选）　从事海上休闲经营活动的经营人，应当依法办理市场主体登记，
正向行为及其限定核对
-/
def check_f8f28f0c95a6_34 : Rule :=
  ⟨"从事海上休闲经营活动的经营人，", .duty, (some "依法"), "办理", "市场主体登记"⟩
theorem rule_f8f28f0c95a6_34 (e : Evidence) :
    review check_f8f28f0c95a6_34 e = .fulfilled ∨ review check_f8f28f0c95a6_34 e = .exercised ∨
      review check_f8f28f0c95a6_34 e = .prohibited ↔ occurred check_f8f28f0c95a6_34 e :=
  event_iff check_f8f28f0c95a6_34 e
example : tests check_f8f28f0c95a6_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
