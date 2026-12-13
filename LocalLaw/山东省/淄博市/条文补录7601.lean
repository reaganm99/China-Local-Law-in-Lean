import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第十三条（节选）　企业事业单位在研究开发、技术改造、技术贸易等工作中，应当进行专利信息跟踪，
正向行为及其限定核对
-/
def check_c70014a067ec_13 : Rule :=
  ⟨"企业事业单位在研究开发、技术改造、技术贸易等工作中，", .duty, none, "进行", "专利信息跟踪"⟩
theorem rule_c70014a067ec_13 (e : Evidence) :
    review check_c70014a067ec_13 e = .fulfilled ∨ review check_c70014a067ec_13 e = .exercised ∨
      review check_c70014a067ec_13 e = .prohibited ↔ occurred check_c70014a067ec_13 e :=
  event_iff check_c70014a067ec_13 e
example : tests check_c70014a067ec_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第九条（节选）　建设和开发利用人防工程和设施，应当享受国家、主管大军区和省、市人民政府规定的优惠政策。
正向行为及其限定核对
-/
def check_be37a6e5850b_9 : Rule :=
  ⟨"建设和开发利用人防工程和设施，", .duty, none, "享受", "国家、主管大军区和省、市人民政府规定的优惠政策"⟩
theorem rule_be37a6e5850b_9 (e : Evidence) :
    review check_be37a6e5850b_9 e = .fulfilled ∨ review check_be37a6e5850b_9 e = .exercised ∨
      review check_be37a6e5850b_9 e = .prohibited ↔ occurred check_be37a6e5850b_9 e :=
  event_iff check_be37a6e5850b_9 e
example : tests check_be37a6e5850b_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第十二条（节选）　人防工程建设规划应当纳入城市总体规划，
正向行为及其限定核对
-/
def check_be37a6e5850b_12 : Rule :=
  ⟨"人防工程建设规划", .duty, none, "纳入", "城市总体规划"⟩
theorem rule_be37a6e5850b_12 (e : Evidence) :
    review check_be37a6e5850b_12 e = .fulfilled ∨ review check_be37a6e5850b_12 e = .exercised ∨
      review check_be37a6e5850b_12 e = .prohibited ↔ occurred check_be37a6e5850b_12 e :=
  event_iff check_be37a6e5850b_12 e
example : tests check_be37a6e5850b_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第十四条（节选）　全域公园城市建设项目设计应当符合无障碍、适老化、适幼化环境建设要求，
正向行为及其限定核对
-/
def check_4e77e667146b_14 : Rule :=
  ⟨"全域公园城市建设项目设计", .duty, none, "符合", "无障碍、适老化、适幼化环境建设要求"⟩
theorem rule_4e77e667146b_14 (e : Evidence) :
    review check_4e77e667146b_14 e = .fulfilled ∨ review check_4e77e667146b_14 e = .exercised ∨
      review check_4e77e667146b_14 e = .prohibited ↔ occurred check_4e77e667146b_14 e :=
  event_iff check_4e77e667146b_14 e
example : tests check_4e77e667146b_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第二十四条（节选）　住房城乡建设、商务、文化和旅游、城市管理等部门应当优化街区形态，
正向行为及其限定核对
-/
def check_4e77e667146b_24 : Rule :=
  ⟨"住房城乡建设、商务、文化和旅游、城市管理等部门", .duty, none, "优化", "街区形态"⟩
theorem rule_4e77e667146b_24 (e : Evidence) :
    review check_4e77e667146b_24 e = .fulfilled ∨ review check_4e77e667146b_24 e = .exercised ∨
      review check_4e77e667146b_24 e = .prohibited ↔ occurred check_4e77e667146b_24 e :=
  event_iff check_4e77e667146b_24 e
example : tests check_4e77e667146b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第九条（节选）　从事公共汽车客运经营的单位应当取得市交通行政主管部门颁发的客运企业经营资质证书、线路经营权证书和工商行政管理部门颁发的营业执照。
正向行为及其限定核对
-/
def check_84ff438e164a_9 : Rule :=
  ⟨"从事公共汽车客运经营的单位", .duty, none, "取得", "市交通行政主管部门颁发的客运企业经营资质证书、线路经营权证书和工商行政管理部门颁发的营业执照"⟩
theorem rule_84ff438e164a_9 (e : Evidence) :
    review check_84ff438e164a_9 e = .fulfilled ∨ review check_84ff438e164a_9 e = .exercised ∨
      review check_84ff438e164a_9 e = .prohibited ↔ occurred check_84ff438e164a_9 e :=
  event_iff check_84ff438e164a_9 e
example : tests check_84ff438e164a_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第七条（节选）　地方史志编纂人员实行专职与兼职相结合，专职编纂人员应当具备相应的专业知识。
正向行为及其限定核对
-/
def check_8b1025dee55c_7 : Rule :=
  ⟨"地方史志编纂人员实行专职与兼职相结合，专职编纂人员", .duty, none, "具备", "相应的专业知识"⟩
theorem rule_8b1025dee55c_7 (e : Evidence) :
    review check_8b1025dee55c_7 e = .fulfilled ∨ review check_8b1025dee55c_7 e = .exercised ∨
      review check_8b1025dee55c_7 e = .prohibited ↔ occurred check_8b1025dee55c_7 e :=
  event_iff check_8b1025dee55c_7 e
example : tests check_8b1025dee55c_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第三十六条（节选）　城市道路应当保持平坦、畅通，
正向行为及其限定核对
-/
def check_a706f4520460_36 : Rule :=
  ⟨"城市道路", .duty, none, "保持", "平坦、畅通"⟩
theorem rule_a706f4520460_36 (e : Evidence) :
    review check_a706f4520460_36 e = .fulfilled ∨ review check_a706f4520460_36 e = .exercised ∨
      review check_a706f4520460_36 e = .prohibited ↔ occurred check_a706f4520460_36 e :=
  event_iff check_a706f4520460_36 e
example : tests check_a706f4520460_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第三十七条（节选）　城市排水应当实行雨水、污水分流，
正向行为及其限定核对
-/
def check_a706f4520460_37 : Rule :=
  ⟨"城市排水", .duty, none, "实行", "雨水、污水分流"⟩
theorem rule_a706f4520460_37 (e : Evidence) :
    review check_a706f4520460_37 e = .fulfilled ∨ review check_a706f4520460_37 e = .exercised ∨
      review check_a706f4520460_37 e = .prohibited ↔ occurred check_a706f4520460_37 e :=
  event_iff check_a706f4520460_37 e
example : tests check_a706f4520460_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第八条（节选）　全社会应当尊重志愿服务组织和志愿者的劳动，
正向行为及其限定核对
-/
def check_f9c9473f78d8_8 : Rule :=
  ⟨"全社会", .duty, none, "尊重", "志愿服务组织和志愿者的劳动"⟩
theorem rule_f9c9473f78d8_8 (e : Evidence) :
    review check_f9c9473f78d8_8 e = .fulfilled ∨ review check_f9c9473f78d8_8 e = .exercised ∨
      review check_f9c9473f78d8_8 e = .prohibited ↔ occurred check_f9c9473f78d8_8 e :=
  event_iff check_f9c9473f78d8_8 e
example : tests check_f9c9473f78d8_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第二十五条（节选）　城市、镇建成区主干路、次干路两侧和重点区域的建筑物外立面和城市公共设施应当保持整洁完好，
正向行为及其限定核对
-/
def check_1c37f3c31ecf_25 : Rule :=
  ⟨"城市、镇建成区主干路、次干路两侧和重点区域的建筑物外立面和城市公共设施", .duty, none, "保持", "整洁完好"⟩
theorem rule_1c37f3c31ecf_25 (e : Evidence) :
    review check_1c37f3c31ecf_25 e = .fulfilled ∨ review check_1c37f3c31ecf_25 e = .exercised ∨
      review check_1c37f3c31ecf_25 e = .prohibited ↔ occurred check_1c37f3c31ecf_25 e :=
  event_iff check_1c37f3c31ecf_25 e
example : tests check_1c37f3c31ecf_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第十五条（节选）　文物保护单位的保养、修缮不得改变文物的原状，
禁止行为与对象同案核对
-/
def check_da961abc1585_15 : Rule :=
  ⟨"文物保护单位的保养、修缮", .ban, none, "改变", "文物的原状"⟩
theorem rule_da961abc1585_15 (e : Evidence) :
    review check_da961abc1585_15 e = .fulfilled ∨ review check_da961abc1585_15 e = .exercised ∨
      review check_da961abc1585_15 e = .prohibited ↔ occurred check_da961abc1585_15 e :=
  event_iff check_da961abc1585_15 e
example : tests check_da961abc1585_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第四条（节选）　区、县林业行政主管部门可以委托乡、镇林业工作机构，
可选行为及其限定核对
-/
def check_bba5986f57b5_4 : Rule :=
  ⟨"区、县林业行政主管部门", .option, none, "委托", "乡、镇林业工作机构"⟩
theorem rule_bba5986f57b5_4 (e : Evidence) :
    review check_bba5986f57b5_4 e = .fulfilled ∨ review check_bba5986f57b5_4 e = .exercised ∨
      review check_bba5986f57b5_4 e = .prohibited ↔ occurred check_bba5986f57b5_4 e :=
  event_iff check_bba5986f57b5_4 e
example : tests check_bba5986f57b5_4 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第十一条（节选）　从事农田作业等活动应当保护林网、林带和路边的树木。
正向行为及其限定核对
-/
def check_bba5986f57b5_11 : Rule :=
  ⟨"从事农田作业等活动", .duty, none, "保护", "林网、林带和路边的树木"⟩
theorem rule_bba5986f57b5_11 (e : Evidence) :
    review check_bba5986f57b5_11 e = .fulfilled ∨ review check_bba5986f57b5_11 e = .exercised ∨
      review check_bba5986f57b5_11 e = .prohibited ↔ occurred check_bba5986f57b5_11 e :=
  event_iff check_bba5986f57b5_11 e
example : tests check_bba5986f57b5_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第十条（节选）　制定水资源保护与开发利用规划，应当进行综合科学考察和调查评价。
正向行为及其限定核对
-/
def check_dc53312064fc_10 : Rule :=
  ⟨"制定水资源保护与开发利用规划，", .duty, none, "进行", "综合科学考察和调查评价"⟩
theorem rule_dc53312064fc_10 (e : Evidence) :
    review check_dc53312064fc_10 e = .fulfilled ∨ review check_dc53312064fc_10 e = .exercised ∨
      review check_dc53312064fc_10 e = .prohibited ↔ occurred check_dc53312064fc_10 e :=
  event_iff check_dc53312064fc_10 e
example : tests check_dc53312064fc_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第十二条（节选）　从事燃气工程勘察、设计、施工、监理等活动，应当依法取得相应等级的资质证书，
正向行为及其限定核对
-/
def check_01e3bef050d1_12 : Rule :=
  ⟨"从事燃气工程勘察、设计、施工、监理等活动，", .duty, (some "依法"), "取得", "相应等级的资质证书"⟩
theorem rule_01e3bef050d1_12 (e : Evidence) :
    review check_01e3bef050d1_12 e = .fulfilled ∨ review check_01e3bef050d1_12 e = .exercised ∨
      review check_01e3bef050d1_12 e = .prohibited ↔ occurred check_01e3bef050d1_12 e :=
  event_iff check_01e3bef050d1_12 e
example : tests check_01e3bef050d1_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第十四条（节选）　从事燃气经营活动，应当依法取得市或者县住房城乡建设主管部门颁发的燃气经营许可证。
正向行为及其限定核对
-/
def check_01e3bef050d1_14 : Rule :=
  ⟨"从事燃气经营活动，", .duty, (some "依法"), "取得", "市或者县住房城乡建设主管部门颁发的燃气经营许可证"⟩
theorem rule_01e3bef050d1_14 (e : Evidence) :
    review check_01e3bef050d1_14 e = .fulfilled ∨ review check_01e3bef050d1_14 e = .exercised ∨
      review check_01e3bef050d1_14 e = .prohibited ↔ occurred check_01e3bef050d1_14 e :=
  event_iff check_01e3bef050d1_14 e
example : tests check_01e3bef050d1_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第四十二条（节选）　接受委托提供物业服务的企业应当具有独立的法人资格，
正向行为及其限定核对
-/
def check_a19fcb1ab656_42 : Rule :=
  ⟨"接受委托提供物业服务的企业", .duty, none, "具有", "独立的法人资格"⟩
theorem rule_a19fcb1ab656_42 (e : Evidence) :
    review check_a19fcb1ab656_42 e = .fulfilled ∨ review check_a19fcb1ab656_42 e = .exercised ∨
      review check_a19fcb1ab656_42 e = .prohibited ↔ occurred check_a19fcb1ab656_42 e :=
  event_iff check_a19fcb1ab656_42 e
example : tests check_a19fcb1ab656_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第二十条（节选）　长途拉运生猪产品，应当使用冷藏车；
正向行为及其限定核对
-/
def check_6c90f1998add_20 : Rule :=
  ⟨"长途拉运生猪产品，", .duty, none, "使用", "冷藏车"⟩
theorem rule_6c90f1998add_20 (e : Evidence) :
    review check_6c90f1998add_20 e = .fulfilled ∨ review check_6c90f1998add_20 e = .exercised ∨
      review check_6c90f1998add_20 e = .prohibited ↔ occurred check_6c90f1998add_20 e :=
  event_iff check_6c90f1998add_20 e
example : tests check_6c90f1998add_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第十条（节选）　电梯供电应当符合国家标准或者电力行业标准，
正向行为及其限定核对
-/
def check_67190466cbb5_10 : Rule :=
  ⟨"电梯供电", .duty, none, "符合", "国家标准或者电力行业标准"⟩
theorem rule_67190466cbb5_10 (e : Evidence) :
    review check_67190466cbb5_10 e = .fulfilled ∨ review check_67190466cbb5_10 e = .exercised ∨
      review check_67190466cbb5_10 e = .prohibited ↔ occurred check_67190466cbb5_10 e :=
  event_iff check_67190466cbb5_10 e
example : tests check_67190466cbb5_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、残疾人联合会、法学会等群团组织以及行业协会、商会、企业事业单位等组织，应当做好本团体、本单位、本组织以及与其职责相关的矛盾纠纷预防化解工作。
正向行为及其限定核对
-/
def check_20d9fd2edc59_7 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、残疾人联合会、法学会等群团组织以及行业协会、商会、企业事业单位等组织，", .duty, none, "做好", "本团体、本单位、本组织以及与其职责相关的矛盾纠纷预防化解工作"⟩
theorem rule_20d9fd2edc59_7 (e : Evidence) :
    review check_20d9fd2edc59_7 e = .fulfilled ∨ review check_20d9fd2edc59_7 e = .exercised ∨
      review check_20d9fd2edc59_7 e = .prohibited ↔ occurred check_20d9fd2edc59_7 e :=
  event_iff check_20d9fd2edc59_7 e
example : tests check_20d9fd2edc59_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第二十八条（节选）　商贸、旅游单位应当进行用能设施节能改造，
正向行为及其限定核对
-/
def check_95c5e029e881_28 : Rule :=
  ⟨"商贸、旅游单位", .duty, none, "进行", "用能设施节能改造"⟩
theorem rule_95c5e029e881_28 (e : Evidence) :
    review check_95c5e029e881_28 e = .fulfilled ∨ review check_95c5e029e881_28 e = .exercised ∨
      review check_95c5e029e881_28 e = .prohibited ↔ occurred check_95c5e029e881_28 e :=
  event_iff check_95c5e029e881_28 e
example : tests check_95c5e029e881_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第六条（节选）　在本市行政区域内取用黄河水资源，应当依法取得取水许可。
正向行为及其限定核对
-/
def check_1dbdd09f77f2_6 : Rule :=
  ⟨"在本市行政区域内取用黄河水资源，", .duty, (some "依法"), "取得", "取水许可"⟩
theorem rule_1dbdd09f77f2_6 (e : Evidence) :
    review check_1dbdd09f77f2_6 e = .fulfilled ∨ review check_1dbdd09f77f2_6 e = .exercised ∨
      review check_1dbdd09f77f2_6 e = .prohibited ↔ occurred check_1dbdd09f77f2_6 e :=
  event_iff check_1dbdd09f77f2_6 e
example : tests check_1dbdd09f77f2_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
