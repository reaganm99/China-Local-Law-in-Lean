import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第八条（节选）　制定、调整依法纳入成本监审目录管理的政府指导价、政府定价,应当进行定价成本监审。
正向行为及其限定核对
-/
def check_236e3f1c5b66_8 : Rule :=
  ⟨"制定、调整依法纳入成本监审目录管理的政府指导价、政府定价,", .duty, none, "进行", "定价成本监审"⟩
theorem rule_236e3f1c5b66_8 (e : Evidence) :
    review check_236e3f1c5b66_8 e = .fulfilled ∨ review check_236e3f1c5b66_8 e = .exercised ∨
      review check_236e3f1c5b66_8 e = .prohibited ↔ occurred check_236e3f1c5b66_8 e :=
  event_iff check_236e3f1c5b66_8 e
example : tests check_236e3f1c5b66_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第二十八条（节选）　供水、供电、供气、供热、排水与污水处理等公用企事业单位应当优化报装办理流程，
正向行为及其限定核对
-/
def check_b9ee649dd88f_28 : Rule :=
  ⟨"供水、供电、供气、供热、排水与污水处理等公用企事业单位", .duty, none, "优化", "报装办理流程"⟩
theorem rule_b9ee649dd88f_28 (e : Evidence) :
    review check_b9ee649dd88f_28 e = .fulfilled ∨ review check_b9ee649dd88f_28 e = .exercised ∨
      review check_b9ee649dd88f_28 e = .prohibited ↔ occurred check_b9ee649dd88f_28 e :=
  event_iff check_b9ee649dd88f_28 e
example : tests check_b9ee649dd88f_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第三条（节选）　供热应当纳入国民经济和社会发展计划，
正向行为及其限定核对
-/
def check_9ebeece0cf03_3 : Rule :=
  ⟨"供热", .duty, none, "纳入", "国民经济和社会发展计划"⟩
theorem rule_9ebeece0cf03_3 (e : Evidence) :
    review check_9ebeece0cf03_3 e = .fulfilled ∨ review check_9ebeece0cf03_3 e = .exercised ∨
      review check_9ebeece0cf03_3 e = .prohibited ↔ occurred check_9ebeece0cf03_3 e :=
  event_iff check_9ebeece0cf03_3 e
example : tests check_9ebeece0cf03_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第五十五条（节选）　停车场经营者或者管理者、停车场信息管理服务平台运营者以及提供互联网停车服务的经营者，应当依法处理用户信息，
正向行为及其限定核对
-/
def check_709e18a77cb9_55 : Rule :=
  ⟨"停车场经营者或者管理者、停车场信息管理服务平台运营者以及提供互联网停车服务的经营者，", .duty, (some "依法"), "处理", "用户信息"⟩
theorem rule_709e18a77cb9_55 (e : Evidence) :
    review check_709e18a77cb9_55 e = .fulfilled ∨ review check_709e18a77cb9_55 e = .exercised ∨
      review check_709e18a77cb9_55 e = .prohibited ↔ occurred check_709e18a77cb9_55 e :=
  event_iff check_709e18a77cb9_55 e
example : tests check_709e18a77cb9_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第二十二条（节选）　有关部门在编制城市和村镇规划、审批建设项目、办理土地征用等事项时,凡涉及到公路建筑控制区的,应当征得公路管理机构的同意。
正向行为及其限定核对
-/
def check_f40cfcc2e551_22 : Rule :=
  ⟨"有关部门在编制城市和村镇规划、审批建设项目、办理土地征用等事项时,凡涉及到公路建筑控制区的,", .duty, none, "征得", "公路管理机构的同意"⟩
theorem rule_f40cfcc2e551_22 (e : Evidence) :
    review check_f40cfcc2e551_22 e = .fulfilled ∨ review check_f40cfcc2e551_22 e = .exercised ∨
      review check_f40cfcc2e551_22 e = .prohibited ↔ occurred check_f40cfcc2e551_22 e :=
  event_iff check_f40cfcc2e551_22 e
example : tests check_f40cfcc2e551_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第二十一条（节选）　发展改革、工业和信息化、市场监督管理等部门应当推动经营主体树立品牌发展绿色导向，
正向行为及其限定核对
-/
def check_c76aa3e69189_21 : Rule :=
  ⟨"发展改革、工业和信息化、市场监督管理等部门", .duty, none, "推动", "经营主体树立品牌发展绿色导向"⟩
theorem rule_c76aa3e69189_21 (e : Evidence) :
    review check_c76aa3e69189_21 e = .fulfilled ∨ review check_c76aa3e69189_21 e = .exercised ∨
      review check_c76aa3e69189_21 e = .prohibited ↔ occurred check_c76aa3e69189_21 e :=
  event_iff check_c76aa3e69189_21 e
example : tests check_c76aa3e69189_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第八条（节选）　商业中心、商贸集聚区、专业批发市场、商业街等的规划建设，应当符合区域功能定位、服务人口、主导产业和空间资源等条件，
正向行为及其限定核对
-/
def check_6334d38d8d0a_8 : Rule :=
  ⟨"商业中心、商贸集聚区、专业批发市场、商业街等的规划建设，", .duty, none, "符合", "区域功能定位、服务人口、主导产业和空间资源等条件"⟩
theorem rule_6334d38d8d0a_8 (e : Evidence) :
    review check_6334d38d8d0a_8 e = .fulfilled ∨ review check_6334d38d8d0a_8 e = .exercised ∨
      review check_6334d38d8d0a_8 e = .prohibited ↔ occurred check_6334d38d8d0a_8 e :=
  event_iff check_6334d38d8d0a_8 e
example : tests check_6334d38d8d0a_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第七条（节选）　地名用字应当使用规范的汉字，
正向行为及其限定核对
-/
def check_757790bf5f3e_7 : Rule :=
  ⟨"地名用字", .duty, none, "使用", "规范的汉字"⟩
theorem rule_757790bf5f3e_7 (e : Evidence) :
    review check_757790bf5f3e_7 e = .fulfilled ∨ review check_757790bf5f3e_7 e = .exercised ∨
      review check_757790bf5f3e_7 e = .prohibited ↔ occurred check_757790bf5f3e_7 e :=
  event_iff check_757790bf5f3e_7 e
example : tests check_757790bf5f3e_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第九条（节选）　城市道路名称应当保持系统性、相关性。
正向行为及其限定核对
-/
def check_757790bf5f3e_9 : Rule :=
  ⟨"城市道路名称", .duty, none, "保持", "系统性、相关性"⟩
theorem rule_757790bf5f3e_9 (e : Evidence) :
    review check_757790bf5f3e_9 e = .fulfilled ∨ review check_757790bf5f3e_9 e = .exercised ∨
      review check_757790bf5f3e_9 e = .prohibited ↔ occurred check_757790bf5f3e_9 e :=
  event_iff check_757790bf5f3e_9 e
example : tests check_757790bf5f3e_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第四条（节选）　城市供水事业应当纳入国民经济和社会发展计划。
正向行为及其限定核对
-/
def check_4b925ffb6665_4 : Rule :=
  ⟨"城市供水事业", .duty, none, "纳入", "国民经济和社会发展计划"⟩
theorem rule_4b925ffb6665_4 (e : Evidence) :
    review check_4b925ffb6665_4 e = .fulfilled ∨ review check_4b925ffb6665_4 e = .exercised ∨
      review check_4b925ffb6665_4 e = .prohibited ↔ occurred check_4b925ffb6665_4 e :=
  event_iff check_4b925ffb6665_4 e
example : tests check_4b925ffb6665_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第九条（节选）　具备条件的,应当采用无负压直接增压供水方式。
正向行为及其限定核对
-/
def check_4b925ffb6665_9 : Rule :=
  ⟨"具备条件的,", .duty, none, "采用", "无负压直接增压供水方式"⟩
theorem rule_4b925ffb6665_9 (e : Evidence) :
    review check_4b925ffb6665_9 e = .fulfilled ∨ review check_4b925ffb6665_9 e = .exercised ∨
      review check_4b925ffb6665_9 e = .prohibited ↔ occurred check_4b925ffb6665_9 e :=
  event_iff check_4b925ffb6665_9 e
example : tests check_4b925ffb6665_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第十七条（节选）　从事城市自来水供水经营的,应当依法取得卫生许可证。
正向行为及其限定核对
-/
def check_4b925ffb6665_17 : Rule :=
  ⟨"从事城市自来水供水经营的,", .duty, (some "依法"), "取得", "卫生许可证"⟩
theorem rule_4b925ffb6665_17 (e : Evidence) :
    review check_4b925ffb6665_17 e = .fulfilled ∨ review check_4b925ffb6665_17 e = .exercised ∨
      review check_4b925ffb6665_17 e = .prohibited ↔ occurred check_4b925ffb6665_17 e :=
  event_iff check_4b925ffb6665_17 e
example : tests check_4b925ffb6665_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第四十三条（节选）　水表池应当保持清洁、完好。
正向行为及其限定核对
-/
def check_4b925ffb6665_43 : Rule :=
  ⟨"水表池", .duty, none, "保持", "清洁、完好"⟩
theorem rule_4b925ffb6665_43 (e : Evidence) :
    review check_4b925ffb6665_43 e = .fulfilled ∨ review check_4b925ffb6665_43 e = .exercised ∨
      review check_4b925ffb6665_43 e = .prohibited ↔ occurred check_4b925ffb6665_43 e :=
  event_iff check_4b925ffb6665_43 e
example : tests check_4b925ffb6665_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第四十四条（节选）　用户对结算水表计量有异议需检测的,应当委托具有法定资质的计量检测机构进行检测。
正向行为及其限定核对
-/
def check_4b925ffb6665_44 : Rule :=
  ⟨"用户对结算水表计量有异议需检测的,", .duty, none, "委托", "具有法定资质的计量检测机构进行检测"⟩
theorem rule_4b925ffb6665_44 (e : Evidence) :
    review check_4b925ffb6665_44 e = .fulfilled ∨ review check_4b925ffb6665_44 e = .exercised ∨
      review check_4b925ffb6665_44 e = .prohibited ↔ occurred check_4b925ffb6665_44 e :=
  event_iff check_4b925ffb6665_44 e
example : tests check_4b925ffb6665_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第四条（节选）　城市公共汽车客运事业应当适应城市经济发展、城市建设、环境保护、人民生活水平及城市公共事业发展的要求,符合城市总体规划,并与其他公共客运交通方式相协调。
正向行为及其限定核对
-/
def check_aad1d9883f2f_4 : Rule :=
  ⟨"城市公共汽车客运事业", .duty, none, "适应", "城市经济发展、城市建设、环境保护、人民生活水平及城市公共事业发展的要求,符合城市总体规划,并与其他公共客运交通方式相协调"⟩
theorem rule_aad1d9883f2f_4 (e : Evidence) :
    review check_aad1d9883f2f_4 e = .fulfilled ∨ review check_aad1d9883f2f_4 e = .exercised ∨
      review check_aad1d9883f2f_4 e = .prohibited ↔ occurred check_aad1d9883f2f_4 e :=
  event_iff check_aad1d9883f2f_4 e
example : tests check_aad1d9883f2f_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第三十一条（节选）　遇有抢险救灾、突发性事件以及重大活动等情况时,客运经营者应当服从市道路运输管理机构、县级市城市公共汽车客运管理部门的统一安排。
正向行为及其限定核对
-/
def check_aad1d9883f2f_31 : Rule :=
  ⟨"遇有抢险救灾、突发性事件以及重大活动等情况时,客运经营者", .duty, none, "服从", "市道路运输管理机构、县级市城市公共汽车客运管理部门的统一安排"⟩
theorem rule_aad1d9883f2f_31 (e : Evidence) :
    review check_aad1d9883f2f_31 e = .fulfilled ∨ review check_aad1d9883f2f_31 e = .exercised ∨
      review check_aad1d9883f2f_31 e = .prohibited ↔ occurred check_aad1d9883f2f_31 e :=
  event_iff check_aad1d9883f2f_31 e
example : tests check_aad1d9883f2f_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第九条（节选）　城市绿地系统规划应当确定城市绿化目标和布局，
正向行为及其限定核对
-/
def check_12abdb80a507_9 : Rule :=
  ⟨"城市绿地系统规划", .duty, none, "确定", "城市绿化目标和布局"⟩
theorem rule_12abdb80a507_9 (e : Evidence) :
    review check_12abdb80a507_9 e = .fulfilled ∨ review check_12abdb80a507_9 e = .exercised ∨
      review check_12abdb80a507_9 e = .prohibited ↔ occurred check_12abdb80a507_9 e :=
  event_iff check_12abdb80a507_9 e
example : tests check_12abdb80a507_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第三条（节选）　各行业(企业)主管部门和用水单位应当做好本行业、本单位的节约用水工作。
正向行为及其限定核对
-/
def check_4d2331ec7b76_3 : Rule :=
  ⟨"各行业(企业)主管部门和用水单位", .duty, none, "做好", "本行业、本单位的节约用水工作"⟩
theorem rule_4d2331ec7b76_3 (e : Evidence) :
    review check_4d2331ec7b76_3 e = .fulfilled ∨ review check_4d2331ec7b76_3 e = .exercised ∨
      review check_4d2331ec7b76_3 e = .prohibited ↔ occurred check_4d2331ec7b76_3 e :=
  event_iff check_4d2331ec7b76_3 e
example : tests check_4d2331ec7b76_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第十六条（节选）　卫生冲刷(含洗车)、建筑材料浸泡等必须使用容器或采取其他节水措施。
正向行为及其限定核对
-/
def check_4d2331ec7b76_16 : Rule :=
  ⟨"卫生冲刷(含洗车)、建筑材料浸泡等", .duty, none, "使用", "容器或采取其他节水措施"⟩
theorem rule_4d2331ec7b76_16 (e : Evidence) :
    review check_4d2331ec7b76_16 e = .fulfilled ∨ review check_4d2331ec7b76_16 e = .exercised ∨
      review check_4d2331ec7b76_16 e = .prohibited ↔ occurred check_4d2331ec7b76_16 e :=
  event_iff check_4d2331ec7b76_16 e
example : tests check_4d2331ec7b76_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第九条（节选）　经批准公布的历史城区、历史文化街区、历史文化名镇名村、历史建筑等应当纳入城市风貌保护名录。
正向行为及其限定核对
-/
def check_f8e0212388ad_9 : Rule :=
  ⟨"经批准公布的历史城区、历史文化街区、历史文化名镇名村、历史建筑等", .duty, none, "纳入", "城市风貌保护名录"⟩
theorem rule_f8e0212388ad_9 (e : Evidence) :
    review check_f8e0212388ad_9 e = .fulfilled ∨ review check_f8e0212388ad_9 e = .exercised ∨
      review check_f8e0212388ad_9 e = .prohibited ↔ occurred check_f8e0212388ad_9 e :=
  event_iff check_f8e0212388ad_9 e
example : tests check_f8e0212388ad_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第十四条（节选）　对城市风貌保护名录中的保护项目，城乡规划主管部门或者相关主管部门应当组织编制专项规划或者控制性详细规划，
正向行为及其限定核对
-/
def check_f8e0212388ad_14 : Rule :=
  ⟨"对城市风貌保护名录中的保护项目，城乡规划主管部门或者相关主管部门", .duty, none, "组织", "编制专项规划或者控制性详细规划"⟩
theorem rule_f8e0212388ad_14 (e : Evidence) :
    review check_f8e0212388ad_14 e = .fulfilled ∨ review check_f8e0212388ad_14 e = .exercised ∨
      review check_f8e0212388ad_14 e = .prohibited ↔ occurred check_f8e0212388ad_14 e :=
  event_iff check_f8e0212388ad_14 e
example : tests check_f8e0212388ad_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第七条（节选）　新闻、出版、广播、电视等单位应当进行男女平等基本国策和维护妇女权益的宣传、教育，
正向行为及其限定核对
-/
def check_aecad8dee743_7 : Rule :=
  ⟨"新闻、出版、广播、电视等单位", .duty, none, "进行", "男女平等基本国策和维护妇女权益的宣传、教育"⟩
theorem rule_aecad8dee743_7 (e : Evidence) :
    review check_aecad8dee743_7 e = .fulfilled ∨ review check_aecad8dee743_7 e = .exercised ∨
      review check_aecad8dee743_7 e = .prohibited ↔ occurred check_aecad8dee743_7 e :=
  event_iff check_aecad8dee743_7 e
example : tests check_aecad8dee743_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第五条（节选）　动员、组织献血的情况应当列入市、区（市）文明单位、文明社区、文明村镇的考评内容。
正向行为及其限定核对
-/
def check_64e46ae96f62_5 : Rule :=
  ⟨"动员、组织献血的情况", .duty, none, "列入", "市、区（市）文明单位、文明社区、文明村镇的考评内容"⟩
theorem rule_64e46ae96f62_5 (e : Evidence) :
    review check_64e46ae96f62_5 e = .fulfilled ∨ review check_64e46ae96f62_5 e = .exercised ∨
      review check_64e46ae96f62_5 e = .prohibited ↔ occurred check_64e46ae96f62_5 e :=
  event_iff check_64e46ae96f62_5 e
example : tests check_64e46ae96f62_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第十条（节选）　从事出租汽车经营，应当具备法律、法规规定的条件，
正向行为及其限定核对
-/
def check_ad6801cd932a_10 : Rule :=
  ⟨"从事出租汽车经营，", .duty, none, "具备", "法律、法规规定的条件"⟩
theorem rule_ad6801cd932a_10 (e : Evidence) :
    review check_ad6801cd932a_10 e = .fulfilled ∨ review check_ad6801cd932a_10 e = .exercised ∨
      review check_ad6801cd932a_10 e = .prohibited ↔ occurred check_ad6801cd932a_10 e :=
  event_iff check_ad6801cd932a_10 e
example : tests check_ad6801cd932a_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第七条（节选）　市、区（市）志愿者协会应当具备社会团体法人条件,经民政部门登记后依法成立。
正向行为及其限定核对
-/
def check_7c01f934b1eb_7 : Rule :=
  ⟨"市、区（市）志愿者协会", .duty, none, "具备", "社会团体法人条件,经民政部门登记后依法成立"⟩
theorem rule_7c01f934b1eb_7 (e : Evidence) :
    review check_7c01f934b1eb_7 e = .fulfilled ∨ review check_7c01f934b1eb_7 e = .exercised ∨
      review check_7c01f934b1eb_7 e = .prohibited ↔ occurred check_7c01f934b1eb_7 e :=
  event_iff check_7c01f934b1eb_7 e
example : tests check_7c01f934b1eb_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第八条（节选）　志愿服务组织以及开展志愿服务活动的其他团体可以申请加入志愿者协会,成为其单位会员或者分支机构。
可选行为及其限定核对
-/
def check_7c01f934b1eb_8 : Rule :=
  ⟨"志愿服务组织以及开展志愿服务活动的其他团体", .option, none, "申请", "加入志愿者协会,成为其单位会员或者分支机构"⟩
theorem rule_7c01f934b1eb_8 (e : Evidence) :
    review check_7c01f934b1eb_8 e = .fulfilled ∨ review check_7c01f934b1eb_8 e = .exercised ∨
      review check_7c01f934b1eb_8 e = .prohibited ↔ occurred check_7c01f934b1eb_8 e :=
  event_iff check_7c01f934b1eb_8 e
example : tests check_7c01f934b1eb_8 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第十二条（节选）　志愿者应当具有相应的民事行为能力。
正向行为及其限定核对
-/
def check_7c01f934b1eb_12 : Rule :=
  ⟨"志愿者", .duty, none, "具有", "相应的民事行为能力"⟩
theorem rule_7c01f934b1eb_12 (e : Evidence) :
    review check_7c01f934b1eb_12 e = .fulfilled ∨ review check_7c01f934b1eb_12 e = .exercised ∨
      review check_7c01f934b1eb_12 e = .prohibited ↔ occurred check_7c01f934b1eb_12 e :=
  event_iff check_7c01f934b1eb_12 e
example : tests check_7c01f934b1eb_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第十条（节选）　大型群众性活动和国家机关、群众团体、国有及国有控股企业、事业单位的公务活动中，不得提供烟草制品，
禁止行为与对象同案核对
-/
def check_21266bedeb7d_10 : Rule :=
  ⟨"大型群众性活动和国家机关、群众团体、国有及国有控股企业、事业单位的公务活动中，", .ban, none, "提供", "烟草制品"⟩
theorem rule_21266bedeb7d_10 (e : Evidence) :
    review check_21266bedeb7d_10 e = .fulfilled ∨ review check_21266bedeb7d_10 e = .exercised ∨
      review check_21266bedeb7d_10 e = .prohibited ↔ occurred check_21266bedeb7d_10 e :=
  event_iff check_21266bedeb7d_10 e
example : tests check_21266bedeb7d_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第十一条（节选）　督学应当依法履行教育督导职责，
正向行为及其限定核对
-/
def check_b1ab4f580d0f_11 : Rule :=
  ⟨"督学", .duty, (some "依法"), "履行", "教育督导职责"⟩
theorem rule_b1ab4f580d0f_11 (e : Evidence) :
    review check_b1ab4f580d0f_11 e = .fulfilled ∨ review check_b1ab4f580d0f_11 e = .exercised ∨
      review check_b1ab4f580d0f_11 e = .prohibited ↔ occurred check_b1ab4f580d0f_11 e :=
  event_iff check_b1ab4f580d0f_11 e
example : tests check_b1ab4f580d0f_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第七条（节选）　公民在公共场所应当自觉遵守公共秩序，
正向行为及其限定核对
-/
def check_4d9f38e8a458_7 : Rule :=
  ⟨"公民在公共场所", .duty, (some "自觉"), "遵守", "公共秩序"⟩
theorem rule_4d9f38e8a458_7 (e : Evidence) :
    review check_4d9f38e8a458_7 e = .fulfilled ∨ review check_4d9f38e8a458_7 e = .exercised ∨
      review check_4d9f38e8a458_7 e = .prohibited ↔ occurred check_4d9f38e8a458_7 e :=
  event_iff check_4d9f38e8a458_7 e
example : tests check_4d9f38e8a458_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第三十二条（节选）　对具备可再生能源利用条件的民用建筑工程，建设单位应当选择合适的可再生能源，
正向行为及其限定核对
-/
def check_f571ba7bf12b_32 : Rule :=
  ⟨"对具备可再生能源利用条件的民用建筑工程，建设单位", .duty, none, "选择", "合适的可再生能源"⟩
theorem rule_f571ba7bf12b_32 (e : Evidence) :
    review check_f571ba7bf12b_32 e = .fulfilled ∨ review check_f571ba7bf12b_32 e = .exercised ∨
      review check_f571ba7bf12b_32 e = .prohibited ↔ occurred check_f571ba7bf12b_32 e :=
  event_iff check_f571ba7bf12b_32 e
example : tests check_f571ba7bf12b_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第七条（节选）　河道整治应当纳入国民经济和社会发展规划、计划。
正向行为及其限定核对
-/
def check_a4849ce809c9_7 : Rule :=
  ⟨"河道整治", .duty, none, "纳入", "国民经济和社会发展规划、计划"⟩
theorem rule_a4849ce809c9_7 (e : Evidence) :
    review check_a4849ce809c9_7 e = .fulfilled ∨ review check_a4849ce809c9_7 e = .exercised ∨
      review check_a4849ce809c9_7 e = .prohibited ↔ occurred check_a4849ce809c9_7 e :=
  event_iff check_a4849ce809c9_7 e
example : tests check_a4849ce809c9_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第十七条（节选）　山海景观视廊范围内应当保持视线通畅、风貌协调，
正向行为及其限定核对
-/
def check_a10912f5ae98_17 : Rule :=
  ⟨"山海景观视廊范围内", .duty, none, "保持", "视线通畅、风貌协调"⟩
theorem rule_a10912f5ae98_17 (e : Evidence) :
    review check_a10912f5ae98_17 e = .fulfilled ∨ review check_a10912f5ae98_17 e = .exercised ∨
      review check_a10912f5ae98_17 e = .prohibited ↔ occurred check_a10912f5ae98_17 e :=
  event_iff check_a10912f5ae98_17 e
example : tests check_a10912f5ae98_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第十二条（节选）　海岸带综合保护与利用专项规划应当确定海岸带保护与利用总体布局，
正向行为及其限定核对
-/
def check_c4af96de9cfd_12 : Rule :=
  ⟨"海岸带综合保护与利用专项规划", .duty, none, "确定", "海岸带保护与利用总体布局"⟩
theorem rule_c4af96de9cfd_12 (e : Evidence) :
    review check_c4af96de9cfd_12 e = .fulfilled ∨ review check_c4af96de9cfd_12 e = .exercised ∨
      review check_c4af96de9cfd_12 e = .prohibited ↔ occurred check_c4af96de9cfd_12 e :=
  event_iff check_c4af96de9cfd_12 e
example : tests check_c4af96de9cfd_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第二十八条（节选）　海岸带范围内，禁止设置大型立柱式户外广告设施和大型落地户外广告设施，
禁止行为与对象同案核对
-/
def check_c4af96de9cfd_28 : Rule :=
  ⟨"海岸带范围内，", .ban, none, "设置", "大型立柱式户外广告设施和大型落地户外广告设施"⟩
theorem rule_c4af96de9cfd_28 (e : Evidence) :
    review check_c4af96de9cfd_28 e = .fulfilled ∨ review check_c4af96de9cfd_28 e = .exercised ∨
      review check_c4af96de9cfd_28 e = .prohibited ↔ occurred check_c4af96de9cfd_28 e :=
  event_iff check_c4af96de9cfd_28 e
example : tests check_c4af96de9cfd_28 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第十三条（节选）　转让养殖证的,受让人应当具备本条例第八条规定的条件,并报经原批准机关批准。
正向行为及其限定核对
-/
def check_0072a0012f50_13 : Rule :=
  ⟨"转让养殖证的,受让人", .duty, none, "具备", "本条例第八条规定的条件,并报经原批准机关批准"⟩
theorem rule_0072a0012f50_13 (e : Evidence) :
    review check_0072a0012f50_13 e = .fulfilled ∨ review check_0072a0012f50_13 e = .exercised ∨
      review check_0072a0012f50_13 e = .prohibited ↔ occurred check_0072a0012f50_13 e :=
  event_iff check_0072a0012f50_13 e
example : tests check_0072a0012f50_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第十一条（节选）　生态环境主管部门应当加强对陆源污染物排放单位的排放设施、处理设施和排放污染物的种类、数量、浓度的监督管理，
正向行为及其限定核对
-/
def check_aaa49c3aa5b6_11 : Rule :=
  ⟨"生态环境主管部门", .duty, none, "加强", "对陆源污染物排放单位的排放设施、处理设施和排放污染物的种类、数量、浓度的监督管理"⟩
theorem rule_aaa49c3aa5b6_11 (e : Evidence) :
    review check_aaa49c3aa5b6_11 e = .fulfilled ∨ review check_aaa49c3aa5b6_11 e = .exercised ∨
      review check_aaa49c3aa5b6_11 e = .prohibited ↔ occurred check_aaa49c3aa5b6_11 e :=
  event_iff check_aaa49c3aa5b6_11 e
example : tests check_aaa49c3aa5b6_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第十四条（节选）　水务管理、海洋发展、发展改革等部门应当优化海水淡化产业布局，
正向行为及其限定核对
-/
def check_911482436ee2_14 : Rule :=
  ⟨"水务管理、海洋发展、发展改革等部门", .duty, none, "优化", "海水淡化产业布局"⟩
theorem rule_911482436ee2_14 (e : Evidence) :
    review check_911482436ee2_14 e = .fulfilled ∨ review check_911482436ee2_14 e = .exercised ∨
      review check_911482436ee2_14 e = .prohibited ↔ occurred check_911482436ee2_14 e :=
  event_iff check_911482436ee2_14 e
example : tests check_911482436ee2_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第二十五条（节选）　燃气用户初次使用燃气的，燃气经营者应当协助用户确认燃气使用场所的安全条件，
正向行为及其限定核对
-/
def check_802428894222_25 : Rule :=
  ⟨"燃气用户初次使用燃气的，燃气经营者", .duty, none, "协助", "用户确认燃气使用场所的安全条件"⟩
theorem rule_802428894222_25 (e : Evidence) :
    review check_802428894222_25 e = .fulfilled ∨ review check_802428894222_25 e = .exercised ∨
      review check_802428894222_25 e = .prohibited ↔ occurred check_802428894222_25 e :=
  event_iff check_802428894222_25 e
example : tests check_802428894222_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第十五条（节选）　业主行使权利不得危及建筑物的安全，
禁止行为与对象同案核对
-/
def check_8eaa158c8689_15 : Rule :=
  ⟨"业主行使权利", .ban, none, "危及", "建筑物的安全"⟩
theorem rule_8eaa158c8689_15 (e : Evidence) :
    review check_8eaa158c8689_15 e = .fulfilled ∨ review check_8eaa158c8689_15 e = .exercised ∨
      review check_8eaa158c8689_15 e = .prohibited ↔ occurred check_8eaa158c8689_15 e :=
  event_iff check_8eaa158c8689_15 e
example : tests check_8eaa158c8689_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第五条（节选）　屠宰供少数民族食用的牛、羊、鸡、鸭，应当尊重少数民族风俗习惯。
正向行为及其限定核对
-/
def check_9e90c60df0fb_5 : Rule :=
  ⟨"屠宰供少数民族食用的牛、羊、鸡、鸭，", .duty, none, "尊重", "少数民族风俗习惯"⟩
theorem rule_9e90c60df0fb_5 (e : Evidence) :
    review check_9e90c60df0fb_5 e = .fulfilled ∨ review check_9e90c60df0fb_5 e = .exercised ∨
      review check_9e90c60df0fb_5 e = .prohibited ↔ occurred check_9e90c60df0fb_5 e :=
  event_iff check_9e90c60df0fb_5 e
example : tests check_9e90c60df0fb_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第二十八条（节选）　市、区(市)人民政府及其有关部门、镇人民政府、街道办事处，以及直接涉及公共安全的企业事业单位，应当实行二十四小时值班制度。
正向行为及其限定核对
-/
def check_4cd48f082797_28 : Rule :=
  ⟨"市、区(市)人民政府及其有关部门、镇人民政府、街道办事处，以及直接涉及公共安全的企业事业单位，", .duty, none, "实行", "二十四小时值班制度"⟩
theorem rule_4cd48f082797_28 (e : Evidence) :
    review check_4cd48f082797_28 e = .fulfilled ∨ review check_4cd48f082797_28 e = .exercised ∨
      review check_4cd48f082797_28 e = .prohibited ↔ occurred check_4cd48f082797_28 e :=
  event_iff check_4cd48f082797_28 e
example : tests check_4cd48f082797_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第二十五条（节选）　任何组织和个人不得阻碍红十字会工作人员依法履行职责，
禁止行为与对象同案核对
-/
def check_f178e0000861_25 : Rule :=
  ⟨"任何组织和个人", .ban, none, "阻碍", "红十字会工作人员依法履行职责"⟩
theorem rule_f178e0000861_25 (e : Evidence) :
    review check_f178e0000861_25 e = .fulfilled ∨ review check_f178e0000861_25 e = .exercised ∨
      review check_f178e0000861_25 e = .prohibited ↔ occurred check_f178e0000861_25 e :=
  event_iff check_f178e0000861_25 e
example : tests check_f178e0000861_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第二十九条（节选）　视力残疾人携带导盲犬进站乘车的，应当出示视力残疾证件和导盲犬证，
正向行为及其限定核对
-/
def check_b80a31a8a63a_29 : Rule :=
  ⟨"视力残疾人携带导盲犬进站乘车的，", .duty, none, "出示", "视力残疾证件和导盲犬证"⟩
theorem rule_b80a31a8a63a_29 (e : Evidence) :
    review check_b80a31a8a63a_29 e = .fulfilled ∨ review check_b80a31a8a63a_29 e = .exercised ∨
      review check_b80a31a8a63a_29 e = .prohibited ↔ occurred check_b80a31a8a63a_29 e :=
  event_iff check_b80a31a8a63a_29 e
example : tests check_b80a31a8a63a_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第十四条（节选）　自然资源和规划部门应当加强建设项目设计方案审查以及规划许可后的监督管理，
正向行为及其限定核对
-/
def check_c24146af72c0_14 : Rule :=
  ⟨"自然资源和规划部门", .duty, none, "加强", "建设项目设计方案审查以及规划许可后的监督管理"⟩
theorem rule_c24146af72c0_14 (e : Evidence) :
    review check_c24146af72c0_14 e = .fulfilled ∨ review check_c24146af72c0_14 e = .exercised ∨
      review check_c24146af72c0_14 e = .prohibited ↔ occurred check_c24146af72c0_14 e :=
  event_iff check_c24146af72c0_14 e
example : tests check_c24146af72c0_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第十二条（节选）　饮用水水源地的确定，应当符合水资源保护规划、水功能区划，
正向行为及其限定核对
-/
def check_018cd44129b4_12 : Rule :=
  ⟨"饮用水水源地的确定，", .duty, none, "符合", "水资源保护规划、水功能区划"⟩
theorem rule_018cd44129b4_12 (e : Evidence) :
    review check_018cd44129b4_12 e = .fulfilled ∨ review check_018cd44129b4_12 e = .exercised ∨
      review check_018cd44129b4_12 e = .prohibited ↔ occurred check_018cd44129b4_12 e :=
  event_iff check_018cd44129b4_12 e
example : tests check_018cd44129b4_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
