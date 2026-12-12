import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第三十七条（节选）　珍宝文物的复制，必须采取安全保护措施，
同一记录办理事项核对
-/
def check_12c9344db151_37 : Rule :=
  ⟨"珍宝文物的复制，必须", false, .actTake, "安全保护措施"⟩
theorem rule_12c9344db151_37 (e : Evidence) :
    review check_12c9344db151_37 e = .matched ↔ backed check_12c9344db151_37 e :=
  matched_iff check_12c9344db151_37 e
example : tests check_12c9344db151_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第十五条（节选）　学生应当遵守法律、法规和学校的管理制度，
同一记录办理事项核对
-/
def check_86f0be16c33f_15 : Rule :=
  ⟨"学生应当", false, .actObserve, "法律、法规和学校的管理制度"⟩
theorem rule_86f0be16c33f_15 (e : Evidence) :
    review check_86f0be16c33f_15 e = .matched ↔ backed check_86f0be16c33f_15 e :=
  matched_iff check_86f0be16c33f_15 e
example : tests check_86f0be16c33f_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第三十六条（节选）　物业服务人应当健全物业服务质量保障措施，
同一记录办理事项核对
-/
def check_f5f9713e0230_36 : Rule :=
  ⟨"物业服务人应当", false, .actStrengthen, "物业服务质量保障措施"⟩
theorem rule_f5f9713e0230_36 (e : Evidence) :
    review check_f5f9713e0230_36 e = .matched ↔ backed check_f5f9713e0230_36 e :=
  matched_iff check_f5f9713e0230_36 e
example : tests check_f5f9713e0230_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第三十四条（节选）　医院、学校、商业中心等人员密集场所，以及车站、轨道交通站点等交通集散地应当设置非机动车停车区域，
同一记录办理事项核对
-/
def check_baf0b35fe86c_34 : Rule :=
  ⟨"医院、学校、商业中心等人员密集场所，以及车站、轨道交通站点等交通集散地应当", false, .actSetUp, "非机动车停车区域"⟩
theorem rule_baf0b35fe86c_34 (e : Evidence) :
    review check_baf0b35fe86c_34 e = .matched ↔ backed check_baf0b35fe86c_34 e :=
  matched_iff check_baf0b35fe86c_34 e
example : tests check_baf0b35fe86c_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第四十二条（节选）　分期领取建设工程规划许可证的，城乡规划主管部门应当明确各类配套设施的建设时序，
同一记录办理事项核对
-/
def check_a3a759068a4b_42 : Rule :=
  ⟨"分期领取建设工程规划许可证的，城乡规划主管部门应当", false, .actSpecify, "各类配套设施的建设时序"⟩
theorem rule_a3a759068a4b_42 (e : Evidence) :
    review check_a3a759068a4b_42 e = .matched ↔ backed check_a3a759068a4b_42 e :=
  matched_iff check_a3a759068a4b_42 e
example : tests check_a3a759068a4b_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第十二条（节选）　市容环境卫生责任人应当履行责任区市容环境卫生保洁责任及市、县、区人民政府确定的门前市容环境卫生管理责任，
同一记录办理事项核对
-/
def check_093afb1bf54f_12 : Rule :=
  ⟨"市容环境卫生责任人应当", false, .actFulfill, "责任区市容环境卫生保洁责任及市、县、区人民政府确定的门前市容环境卫生管理责任"⟩
theorem rule_093afb1bf54f_12 (e : Evidence) :
    review check_093afb1bf54f_12 e = .matched ↔ backed check_093afb1bf54f_12 e :=
  matched_iff check_093afb1bf54f_12 e
example : tests check_093afb1bf54f_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第二十三条（节选）　市生态环境主管部门应当组织开展城市河渠水质监测，
同一记录办理事项核对
-/
def check_cb13cb02385b_23 : Rule :=
  ⟨"市生态环境主管部门应当", false, .actOrganizeWork, "城市河渠水质监测"⟩
theorem rule_cb13cb02385b_23 (e : Evidence) :
    review check_cb13cb02385b_23 e = .matched ↔ backed check_cb13cb02385b_23 e :=
  matched_iff check_cb13cb02385b_23 e
example : tests check_cb13cb02385b_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第十五条（节选）　市城乡规划、城市绿化行政主管部门应当建立保护城市绿线举报制度并向社会公布举报电话，
同一记录办理事项核对
-/
def check_5c446d6390f4_15 : Rule :=
  ⟨"市城乡规划、城市绿化行政主管部门应当", false, .actBuild, "保护城市绿线举报制度并向社会公布举报电话"⟩
theorem rule_5c446d6390f4_15 (e : Evidence) :
    review check_5c446d6390f4_15 e = .matched ↔ backed check_5c446d6390f4_15 e :=
  matched_iff check_5c446d6390f4_15 e
example : tests check_5c446d6390f4_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第十四条（节选）　洛阳三彩文化代表性传承人、技艺代表人和工艺美术大师应当履行洛阳三彩文化的保护、传承、研究、宣传等义务。
同一记录办理事项核对
-/
def check_5bb76533898f_14 : Rule :=
  ⟨"洛阳三彩文化代表性传承人、技艺代表人和工艺美术大师应当", false, .actFulfill, "洛阳三彩文化的保护、传承、研究、宣传等义务"⟩
theorem rule_5bb76533898f_14 (e : Evidence) :
    review check_5bb76533898f_14 e = .matched ↔ backed check_5bb76533898f_14 e :=
  matched_iff check_5bb76533898f_14 e
example : tests check_5bb76533898f_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第三十三条（节选）　湿地所在地乡（镇）人民政府和街道办事处应当建立巡查制度，
同一记录办理事项核对
-/
def check_feaebb307d06_33 : Rule :=
  ⟨"湿地所在地乡（镇）人民政府和街道办事处应当", false, .actBuild, "巡查制度"⟩
theorem rule_feaebb307d06_33 (e : Evidence) :
    review check_feaebb307d06_33 e = .matched ↔ backed check_feaebb307d06_33 e :=
  matched_iff check_feaebb307d06_33 e
example : tests check_feaebb307d06_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第五条（节选）　环境保护教育是全社会的共同责任，一切有受教育能力的公民都应当接受环境保护教育。
同一记录办理事项核对
-/
def check_bc61a6a7e48a_5 : Rule :=
  ⟨"环境保护教育是全社会的共同责任，一切有受教育能力的公民都应当", false, .actUndergo, "环境保护教育"⟩
theorem rule_bc61a6a7e48a_5 (e : Evidence) :
    review check_bc61a6a7e48a_5 e = .matched ↔ backed check_bc61a6a7e48a_5 e :=
  matched_iff check_bc61a6a7e48a_5 e
example : tests check_bc61a6a7e48a_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第七条（节选）　新闻媒体应当开展节约用水的公益宣传，
同一记录办理事项核对
-/
def check_e0e9044255aa_7 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "节约用水的公益宣传"⟩
theorem rule_e0e9044255aa_7 (e : Evidence) :
    review check_e0e9044255aa_7 e = .matched ↔ backed check_e0e9044255aa_7 e :=
  matched_iff check_e0e9044255aa_7 e
example : tests check_e0e9044255aa_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第十五条（节选）　龙门石窟保护范围、建设控制地带和龙门景区的四至范围应当设立保护标志、界桩等设施，
同一记录办理事项核对
-/
def check_6b80aebe99ad_15 : Rule :=
  ⟨"龙门石窟保护范围、建设控制地带和龙门景区的四至范围应当", false, .actCreate, "保护标志、界桩等设施"⟩
theorem rule_6b80aebe99ad_15 (e : Evidence) :
    review check_6b80aebe99ad_15 e = .matched ↔ backed check_6b80aebe99ad_15 e :=
  matched_iff check_6b80aebe99ad_15 e
example : tests check_6b80aebe99ad_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第二十一条（节选）　在龙门石窟保护范围内禁止打井，在龙门景区内的其他地区确需打井的，应当征求龙门管委会的意见，
同一记录办理事项核对
-/
def check_6b80aebe99ad_21 : Rule :=
  ⟨"在龙门石窟保护范围内禁止打井，在龙门景区内的其他地区确需打井的，应当", false, .actSeek, "龙门管委会的意见"⟩
theorem rule_6b80aebe99ad_21 (e : Evidence) :
    review check_6b80aebe99ad_21 e = .matched ↔ backed check_6b80aebe99ad_21 e :=
  matched_iff check_6b80aebe99ad_21 e
example : tests check_6b80aebe99ad_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
