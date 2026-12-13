import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第三十三条（节选）　高新区应当发展政府性融资担保机构，
正向行为及其限定核对
-/
def check_06886133f445_33 : Rule :=
  ⟨"高新区", .duty, none, "发展", "政府性融资担保机构"⟩
theorem rule_06886133f445_33 (e : Evidence) :
    review check_06886133f445_33 e = .fulfilled ∨ review check_06886133f445_33 e = .exercised ∨
      review check_06886133f445_33 e = .prohibited ↔ occurred check_06886133f445_33 e :=
  event_iff check_06886133f445_33 e
example : tests check_06886133f445_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第十五条（节选）　本行政区域内饲养的犬只实行犬狂犬病强制免疫制度,养犬人应当依法履行强制免疫义务，
正向行为及其限定核对
-/
def check_6bfb76cfe082_15 : Rule :=
  ⟨"本行政区域内饲养的犬只实行犬狂犬病强制免疫制度,养犬人", .duty, (some "依法"), "履行", "强制免疫义务"⟩
theorem rule_6bfb76cfe082_15 (e : Evidence) :
    review check_6bfb76cfe082_15 e = .fulfilled ∨ review check_6bfb76cfe082_15 e = .exercised ∨
      review check_6bfb76cfe082_15 e = .prohibited ↔ occurred check_6bfb76cfe082_15 e :=
  event_iff check_6bfb76cfe082_15 e
example : tests check_6bfb76cfe082_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第四十条（节选）　古城内的新建、扩建、改建建筑应当尊重传统建筑特色，
正向行为及其限定核对
-/
def check_58cdca8ade8f_40 : Rule :=
  ⟨"古城内的新建、扩建、改建建筑", .duty, none, "尊重", "传统建筑特色"⟩
theorem rule_58cdca8ade8f_40 (e : Evidence) :
    review check_58cdca8ade8f_40 e = .fulfilled ∨ review check_58cdca8ade8f_40 e = .exercised ∨
      review check_58cdca8ade8f_40 e = .prohibited ↔ occurred check_58cdca8ade8f_40 e :=
  event_iff check_58cdca8ade8f_40 e
example : tests check_58cdca8ade8f_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第四条（节选）　城市公共汽车客运事业发展所需资金，应当纳入市、县级人民政府公共财政预算。
正向行为及其限定核对
-/
def check_5d78b5f33c4b_4 : Rule :=
  ⟨"城市公共汽车客运事业发展所需资金，", .duty, none, "纳入", "市、县级人民政府公共财政预算"⟩
theorem rule_5d78b5f33c4b_4 (e : Evidence) :
    review check_5d78b5f33c4b_4 e = .fulfilled ∨ review check_5d78b5f33c4b_4 e = .exercised ∨
      review check_5d78b5f33c4b_4 e = .prohibited ↔ occurred check_5d78b5f33c4b_4 e :=
  event_iff check_5d78b5f33c4b_4 e
example : tests check_5d78b5f33c4b_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第二十六条（节选）　适宜绿化的闲置土地，土地使用权人、管理人或者建设单位应当进行临时绿化。
正向行为及其限定核对
-/
def check_c0c1300d0bb2_26 : Rule :=
  ⟨"适宜绿化的闲置土地，土地使用权人、管理人或者建设单位", .duty, none, "进行", "临时绿化"⟩
theorem rule_c0c1300d0bb2_26 (e : Evidence) :
    review check_c0c1300d0bb2_26 e = .fulfilled ∨ review check_c0c1300d0bb2_26 e = .exercised ∨
      review check_c0c1300d0bb2_26 e = .prohibited ↔ occurred check_c0c1300d0bb2_26 e :=
  event_iff check_c0c1300d0bb2_26 e
example : tests check_c0c1300d0bb2_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第二十七条（节选）　城市绿地内道路、广场等的铺装，应当采用透气、透水的环保材料。
正向行为及其限定核对
-/
def check_c0c1300d0bb2_27 : Rule :=
  ⟨"城市绿地内道路、广场等的铺装，", .duty, none, "采用", "透气、透水的环保材料"⟩
theorem rule_c0c1300d0bb2_27 (e : Evidence) :
    review check_c0c1300d0bb2_27 e = .fulfilled ∨ review check_c0c1300d0bb2_27 e = .exercised ∨
      review check_c0c1300d0bb2_27 e = .prohibited ↔ occurred check_c0c1300d0bb2_27 e :=
  event_iff check_c0c1300d0bb2_27 e
example : tests check_c0c1300d0bb2_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第十四条（节选）　建筑物、构筑物的外立面应当保持整洁、完好、美观，
正向行为及其限定核对
-/
def check_85481e54e05b_14 : Rule :=
  ⟨"建筑物、构筑物的外立面", .duty, none, "保持", "整洁、完好、美观"⟩
theorem rule_85481e54e05b_14 (e : Evidence) :
    review check_85481e54e05b_14 e = .fulfilled ∨ review check_85481e54e05b_14 e = .exercised ∨
      review check_85481e54e05b_14 e = .prohibited ↔ occurred check_85481e54e05b_14 e :=
  event_iff check_85481e54e05b_14 e
example : tests check_85481e54e05b_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第二十七条（节选）　传统生产工艺、手工技能等非物质工业遗产应当做好工艺流程等相关档案资料的保护，
正向行为及其限定核对
-/
def check_0f896e9abd33_27 : Rule :=
  ⟨"传统生产工艺、手工技能等非物质工业遗产", .duty, none, "做好", "工艺流程等相关档案资料的保护"⟩
theorem rule_0f896e9abd33_27 (e : Evidence) :
    review check_0f896e9abd33_27 e = .fulfilled ∨ review check_0f896e9abd33_27 e = .exercised ∨
      review check_0f896e9abd33_27 e = .prohibited ↔ occurred check_0f896e9abd33_27 e :=
  event_iff check_0f896e9abd33_27 e
example : tests check_0f896e9abd33_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第七条（节选）　河道的整治与建设，应当服从流域综合规划和城市防洪规划，
正向行为及其限定核对
-/
def check_75e68386fdae_7 : Rule :=
  ⟨"河道的整治与建设，", .duty, none, "服从", "流域综合规划和城市防洪规划"⟩
theorem rule_75e68386fdae_7 (e : Evidence) :
    review check_75e68386fdae_7 e = .fulfilled ∨ review check_75e68386fdae_7 e = .exercised ∨
      review check_75e68386fdae_7 e = .prohibited ↔ occurred check_75e68386fdae_7 e :=
  event_iff check_75e68386fdae_7 e
example : tests check_75e68386fdae_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第十条（节选）　文化广电和旅游、教育、科技、新闻等部门，应当做好清西陵保护的宣传教育工作。
正向行为及其限定核对
-/
def check_4166e0b9b397_10 : Rule :=
  ⟨"文化广电和旅游、教育、科技、新闻等部门，", .duty, none, "做好", "清西陵保护的宣传教育工作"⟩
theorem rule_4166e0b9b397_10 (e : Evidence) :
    review check_4166e0b9b397_10 e = .fulfilled ∨ review check_4166e0b9b397_10 e = .exercised ∨
      review check_4166e0b9b397_10 e = .prohibited ↔ occurred check_4166e0b9b397_10 e :=
  event_iff check_4166e0b9b397_10 e
example : tests check_4166e0b9b397_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第二十三条（节选）　教育、人力资源和社会保障等部门应当完善符合职业教育产教融合特点的教师招聘方式。
正向行为及其限定核对
-/
def check_47a37fefe171_23 : Rule :=
  ⟨"教育、人力资源和社会保障等部门", .duty, none, "完善", "符合职业教育产教融合特点的教师招聘方式"⟩
theorem rule_47a37fefe171_23 (e : Evidence) :
    review check_47a37fefe171_23 e = .fulfilled ∨ review check_47a37fefe171_23 e = .exercised ∨
      review check_47a37fefe171_23 e = .prohibited ↔ occurred check_47a37fefe171_23 e :=
  event_iff check_47a37fefe171_23 e
example : tests check_47a37fefe171_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
