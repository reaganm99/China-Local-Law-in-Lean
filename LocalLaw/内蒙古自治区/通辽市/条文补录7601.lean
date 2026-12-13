import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第十四条（节选）　起草部门应当进行调查研究，
正向行为及其限定核对
-/
def check_a8ecf7dec67f_14 : Rule :=
  ⟨"起草部门", .duty, none, "进行", "调查研究"⟩
theorem rule_a8ecf7dec67f_14 (e : Evidence) :
    review check_a8ecf7dec67f_14 e = .fulfilled ∨ review check_a8ecf7dec67f_14 e = .exercised ∨
      review check_a8ecf7dec67f_14 e = .prohibited ↔ occurred check_a8ecf7dec67f_14 e :=
  event_iff check_a8ecf7dec67f_14 e
example : tests check_a8ecf7dec67f_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第六十二条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_a8ecf7dec67f_62 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_a8ecf7dec67f_62 (e : Evidence) :
    review check_a8ecf7dec67f_62 e = .fulfilled ∨ review check_a8ecf7dec67f_62 e = .exercised ∨
      review check_a8ecf7dec67f_62 e = .prohibited ↔ occurred check_a8ecf7dec67f_62 e :=
  event_iff check_a8ecf7dec67f_62 e
example : tests check_a8ecf7dec67f_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第六条（节选）　各级人民政府、本条例第四条规定的有关部门、新闻媒体、机场、车站等公共场所的经营或者管理单位，应当加强城市市容和环境卫生科学、法律知识的宣传教育。
正向行为及其限定核对
-/
def check_a49dbf7bc2f6_6 : Rule :=
  ⟨"各级人民政府、本条例第四条规定的有关部门、新闻媒体、机场、车站等公共场所的经营或者管理单位，", .duty, none, "加强", "城市市容和环境卫生科学、法律知识的宣传教育"⟩
theorem rule_a49dbf7bc2f6_6 (e : Evidence) :
    review check_a49dbf7bc2f6_6 e = .fulfilled ∨ review check_a49dbf7bc2f6_6 e = .exercised ∨
      review check_a49dbf7bc2f6_6 e = .prohibited ↔ occurred check_a49dbf7bc2f6_6 e :=
  event_iff check_a49dbf7bc2f6_6 e
example : tests check_a49dbf7bc2f6_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第二十六条（节选）　在实行城市化管理的区域运行的交通运输工具，应当保持外型完好、整洁。
正向行为及其限定核对
-/
def check_a49dbf7bc2f6_26 : Rule :=
  ⟨"在实行城市化管理的区域运行的交通运输工具，", .duty, none, "保持", "外型完好、整洁"⟩
theorem rule_a49dbf7bc2f6_26 (e : Evidence) :
    review check_a49dbf7bc2f6_26 e = .fulfilled ∨ review check_a49dbf7bc2f6_26 e = .exercised ∨
      review check_a49dbf7bc2f6_26 e = .prohibited ↔ occurred check_a49dbf7bc2f6_26 e :=
  event_iff check_a49dbf7bc2f6_26 e
example : tests check_a49dbf7bc2f6_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第二十四条（节选）　排水主管部门可以委托排水服务企业或者第三方技术服务单位，
可选行为及其限定核对
-/
def check_b81ffa0b4bf9_24 : Rule :=
  ⟨"排水主管部门", .option, none, "委托", "排水服务企业或者第三方技术服务单位"⟩
theorem rule_b81ffa0b4bf9_24 (e : Evidence) :
    review check_b81ffa0b4bf9_24 e = .fulfilled ∨ review check_b81ffa0b4bf9_24 e = .exercised ∨
      review check_b81ffa0b4bf9_24 e = .prohibited ↔ occurred check_b81ffa0b4bf9_24 e :=
  event_iff check_b81ffa0b4bf9_24 e
example : tests check_b81ffa0b4bf9_24 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第十二条（节选）　有组织排放应当符合国家、自治区规定的排放标准、排放总量。
正向行为及其限定核对
-/
def check_85a8039595e2_12 : Rule :=
  ⟨"有组织排放", .duty, none, "符合", "国家、自治区规定的排放标准、排放总量"⟩
theorem rule_85a8039595e2_12 (e : Evidence) :
    review check_85a8039595e2_12 e = .fulfilled ∨ review check_85a8039595e2_12 e = .exercised ∨
      review check_85a8039595e2_12 e = .prohibited ↔ occurred check_85a8039595e2_12 e :=
  event_iff check_85a8039595e2_12 e
example : tests check_85a8039595e2_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第十四条（节选）　市、旗县级人民政府应当统一规划建设监测网络，
正向行为及其限定核对
-/
def check_aaaf00b61ab1_14 : Rule :=
  ⟨"市、旗县级人民政府", .duty, (some "统一"), "规划", "建设监测网络"⟩
theorem rule_aaaf00b61ab1_14 (e : Evidence) :
    review check_aaaf00b61ab1_14 e = .fulfilled ∨ review check_aaaf00b61ab1_14 e = .exercised ∨
      review check_aaaf00b61ab1_14 e = .prohibited ↔ occurred check_aaaf00b61ab1_14 e :=
  event_iff check_aaaf00b61ab1_14 e
example : tests check_aaaf00b61ab1_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第十一条（节选）　校外托管机构提供餐饮服务的，应当设置专用备餐间或者专用操作区，
正向行为及其限定核对
-/
def check_de3ca5baed3b_11 : Rule :=
  ⟨"校外托管机构提供餐饮服务的，", .duty, none, "设置", "专用备餐间或者专用操作区"⟩
theorem rule_de3ca5baed3b_11 (e : Evidence) :
    review check_de3ca5baed3b_11 e = .fulfilled ∨ review check_de3ca5baed3b_11 e = .exercised ∨
      review check_de3ca5baed3b_11 e = .prohibited ↔ occurred check_de3ca5baed3b_11 e :=
  event_iff check_de3ca5baed3b_11 e
example : tests check_de3ca5baed3b_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第十七条（节选）　学校在职教师、其他工作人员不得设立校外托管机构，
禁止行为与对象同案核对
-/
def check_de3ca5baed3b_17 : Rule :=
  ⟨"学校在职教师、其他工作人员", .ban, none, "设立", "校外托管机构"⟩
theorem rule_de3ca5baed3b_17 (e : Evidence) :
    review check_de3ca5baed3b_17 e = .fulfilled ∨ review check_de3ca5baed3b_17 e = .exercised ∨
      review check_de3ca5baed3b_17 e = .prohibited ↔ occurred check_de3ca5baed3b_17 e :=
  event_iff check_de3ca5baed3b_17 e
example : tests check_de3ca5baed3b_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第十九条（节选）　负有校外托管机构监督管理职责的部门和机构，可以采取单独或者联合检查方式对校外托管机构开展监督检查，
可选行为及其限定核对
-/
def check_de3ca5baed3b_19 : Rule :=
  ⟨"负有校外托管机构监督管理职责的部门和机构，", .option, none, "采取", "单独或者联合检查方式对校外托管机构开展监督检查"⟩
theorem rule_de3ca5baed3b_19 (e : Evidence) :
    review check_de3ca5baed3b_19 e = .fulfilled ∨ review check_de3ca5baed3b_19 e = .exercised ∨
      review check_de3ca5baed3b_19 e = .prohibited ↔ occurred check_de3ca5baed3b_19 e :=
  event_iff check_de3ca5baed3b_19 e
example : tests check_de3ca5baed3b_19 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第八条（节选）　广播、电视、报刊、网络等新闻媒体应当做好宣传移风易俗法规及政策、报道先进事迹、依法曝光典型案例、制作和刊播公益广告等工作。
正向行为及其限定核对
-/
def check_bb92fda25d60_8 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体", .duty, none, "做好", "宣传移风易俗法规及政策、报道先进事迹、依法曝光典型案例、制作和刊播公益广告等工作"⟩
theorem rule_bb92fda25d60_8 (e : Evidence) :
    review check_bb92fda25d60_8 e = .fulfilled ∨ review check_bb92fda25d60_8 e = .exercised ∨
      review check_bb92fda25d60_8 e = .prohibited ↔ occurred check_bb92fda25d60_8 e :=
  event_iff check_bb92fda25d60_8 e
example : tests check_bb92fda25d60_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第十二条（节选）　殡仪馆、火葬场、骨灰堂、墓园应当加强殡葬服务设施建设，
正向行为及其限定核对
-/
def check_bb92fda25d60_12 : Rule :=
  ⟨"殡仪馆、火葬场、骨灰堂、墓园", .duty, none, "加强", "殡葬服务设施建设"⟩
theorem rule_bb92fda25d60_12 (e : Evidence) :
    review check_bb92fda25d60_12 e = .fulfilled ∨ review check_bb92fda25d60_12 e = .exercised ∨
      review check_bb92fda25d60_12 e = .prohibited ↔ occurred check_bb92fda25d60_12 e :=
  event_iff check_bb92fda25d60_12 e
example : tests check_bb92fda25d60_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
