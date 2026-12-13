import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第六十八条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_8dabf71afec6_68 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_8dabf71afec6_68 (e : Evidence) :
    (review check_8dabf71afec6_68 e = present check_8dabf71afec6_68.mode ↔ eligible check_8dabf71afec6_68 e ∧
      e.confirms check_8dabf71afec6_68.conduct = .yes ∧ e.refutes check_8dabf71afec6_68.conduct = .no) ∧
    (review check_8dabf71afec6_68 e = absent check_8dabf71afec6_68.mode ↔ eligible check_8dabf71afec6_68 e ∧
      e.confirms check_8dabf71afec6_68.conduct = .no ∧ e.refutes check_8dabf71afec6_68.conduct = .yes) ∧
    (review check_8dabf71afec6_68 e = .conflict ↔ eligible check_8dabf71afec6_68 e ∧
      e.confirms check_8dabf71afec6_68.conduct = .yes ∧ e.refutes check_8dabf71afec6_68.conduct = .yes) :=
  outcomes check_8dabf71afec6_68 e
example : tests check_8dabf71afec6_68 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第十九条（节选）　居家养老服务应当以居家老年人的服务需求为导向，坚持自愿选择、就近便利、安全优质、价格合理的原则。
应为事项正反记录核对
-/
def check_f9d788f9021c_19 : Rule :=
  ⟨"居家养老服务", .duty, "以居家老年人的服务需求为导向，坚持自愿选择、就近便利、安全优质、价格合理的原则"⟩
theorem rule_f9d788f9021c_19 (e : Evidence) :
    (review check_f9d788f9021c_19 e = present check_f9d788f9021c_19.mode ↔ eligible check_f9d788f9021c_19 e ∧
      e.confirms check_f9d788f9021c_19.conduct = .yes ∧ e.refutes check_f9d788f9021c_19.conduct = .no) ∧
    (review check_f9d788f9021c_19 e = absent check_f9d788f9021c_19.mode ↔ eligible check_f9d788f9021c_19 e ∧
      e.confirms check_f9d788f9021c_19.conduct = .no ∧ e.refutes check_f9d788f9021c_19.conduct = .yes) ∧
    (review check_f9d788f9021c_19 e = .conflict ↔ eligible check_f9d788f9021c_19 e ∧
      e.confirms check_f9d788f9021c_19.conduct = .yes ∧ e.refutes check_f9d788f9021c_19.conduct = .yes) :=
  outcomes check_f9d788f9021c_19 e
example : tests check_f9d788f9021c_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第三十二条（节选）　市、文登区人民政府农业农村、市场监督管理等部门，应当督促和指导文登西洋参生产经营者做好质量安全管理工作。
应为事项正反记录核对
-/
def check_f1b72052fde5_32 : Rule :=
  ⟨"市、文登区人民政府农业农村、市场监督管理等部门，", .duty, "督促和指导文登西洋参生产经营者做好质量安全管理工作"⟩
theorem rule_f1b72052fde5_32 (e : Evidence) :
    (review check_f1b72052fde5_32 e = present check_f1b72052fde5_32.mode ↔ eligible check_f1b72052fde5_32 e ∧
      e.confirms check_f1b72052fde5_32.conduct = .yes ∧ e.refutes check_f1b72052fde5_32.conduct = .no) ∧
    (review check_f1b72052fde5_32 e = absent check_f1b72052fde5_32.mode ↔ eligible check_f1b72052fde5_32 e ∧
      e.confirms check_f1b72052fde5_32.conduct = .no ∧ e.refutes check_f1b72052fde5_32.conduct = .yes) ∧
    (review check_f1b72052fde5_32 e = .conflict ↔ eligible check_f1b72052fde5_32 e ∧
      e.confirms check_f1b72052fde5_32.conduct = .yes ∧ e.refutes check_f1b72052fde5_32.conduct = .yes) :=
  outcomes check_f1b72052fde5_32 e
example : tests check_f1b72052fde5_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第三十八条（节选）　市、文登区人民政府及其有关部门应当重视文登西洋参文化的保护与传承，采取有效措施推动文登西洋参特色村镇和主题园区建设，搜集、研究和利用文登西洋参的传统种植加工技艺、饮食文化、民风民俗、故事传说等文化资源。
应为事项正反记录核对
-/
def check_f1b72052fde5_38 : Rule :=
  ⟨"市、文登区人民政府及其有关部门", .duty, "重视文登西洋参文化的保护与传承，采取有效措施推动文登西洋参特色村镇和主题园区建设，搜集、研究和利用文登西洋参的传统种植加工技艺、饮食文化、民风民俗、故事传说等文化资源"⟩
theorem rule_f1b72052fde5_38 (e : Evidence) :
    (review check_f1b72052fde5_38 e = present check_f1b72052fde5_38.mode ↔ eligible check_f1b72052fde5_38 e ∧
      e.confirms check_f1b72052fde5_38.conduct = .yes ∧ e.refutes check_f1b72052fde5_38.conduct = .no) ∧
    (review check_f1b72052fde5_38 e = absent check_f1b72052fde5_38.mode ↔ eligible check_f1b72052fde5_38 e ∧
      e.confirms check_f1b72052fde5_38.conduct = .no ∧ e.refutes check_f1b72052fde5_38.conduct = .yes) ∧
    (review check_f1b72052fde5_38 e = .conflict ↔ eligible check_f1b72052fde5_38 e ∧
      e.confirms check_f1b72052fde5_38.conduct = .yes ∧ e.refutes check_f1b72052fde5_38.conduct = .yes) :=
  outcomes check_f1b72052fde5_38 e
example : tests check_f1b72052fde5_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第十九条（节选）　在优化利用区域应当科学布局占用海岸带的建设项目，合理控制建设项目规模，提高利用效率。
应为事项正反记录核对
-/
def check_329ec2c4b1d8_19 : Rule :=
  ⟨"在优化利用区域", .duty, "科学布局占用海岸带的建设项目，合理控制建设项目规模，提高利用效率"⟩
theorem rule_329ec2c4b1d8_19 (e : Evidence) :
    (review check_329ec2c4b1d8_19 e = present check_329ec2c4b1d8_19.mode ↔ eligible check_329ec2c4b1d8_19 e ∧
      e.confirms check_329ec2c4b1d8_19.conduct = .yes ∧ e.refutes check_329ec2c4b1d8_19.conduct = .no) ∧
    (review check_329ec2c4b1d8_19 e = absent check_329ec2c4b1d8_19.mode ↔ eligible check_329ec2c4b1d8_19 e ∧
      e.confirms check_329ec2c4b1d8_19.conduct = .no ∧ e.refutes check_329ec2c4b1d8_19.conduct = .yes) ∧
    (review check_329ec2c4b1d8_19 e = .conflict ↔ eligible check_329ec2c4b1d8_19 e ∧
      e.confirms check_329ec2c4b1d8_19.conduct = .yes ∧ e.refutes check_329ec2c4b1d8_19.conduct = .yes) :=
  outcomes check_329ec2c4b1d8_19 e
example : tests check_329ec2c4b1d8_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第十二条（节选）　编制停车场专项规划应当兼顾资源节约利用和停车需求调控，处理好当前需求与城市长远发展、经济发展与居民生活需求的关系。
应为事项正反记录核对
-/
def check_a351da003a05_12 : Rule :=
  ⟨"编制停车场专项规划", .duty, "兼顾资源节约利用和停车需求调控，处理好当前需求与城市长远发展、经济发展与居民生活需求的关系"⟩
theorem rule_a351da003a05_12 (e : Evidence) :
    (review check_a351da003a05_12 e = present check_a351da003a05_12.mode ↔ eligible check_a351da003a05_12 e ∧
      e.confirms check_a351da003a05_12.conduct = .yes ∧ e.refutes check_a351da003a05_12.conduct = .no) ∧
    (review check_a351da003a05_12 e = absent check_a351da003a05_12.mode ↔ eligible check_a351da003a05_12 e ∧
      e.confirms check_a351da003a05_12.conduct = .no ∧ e.refutes check_a351da003a05_12.conduct = .yes) ∧
    (review check_a351da003a05_12 e = .conflict ↔ eligible check_a351da003a05_12 e ∧
      e.confirms check_a351da003a05_12.conduct = .yes ∧ e.refutes check_a351da003a05_12.conduct = .yes) :=
  outcomes check_a351da003a05_12 e
example : tests check_a351da003a05_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第十三条（节选）　公园规划应当融合历史、文化、艺术、时代特征等元素，突出公园文化艺术内涵和地域特色，完善文化娱乐、科普教育、健身休闲、调蓄防涝、防灾避险等综合功能。
应为事项正反记录核对
-/
def check_a351da003a05_13 : Rule :=
  ⟨"公园规划", .duty, "融合历史、文化、艺术、时代特征等元素，突出公园文化艺术内涵和地域特色，完善文化娱乐、科普教育、健身休闲、调蓄防涝、防灾避险等综合功能"⟩
theorem rule_a351da003a05_13 (e : Evidence) :
    (review check_a351da003a05_13 e = present check_a351da003a05_13.mode ↔ eligible check_a351da003a05_13 e ∧
      e.confirms check_a351da003a05_13.conduct = .yes ∧ e.refutes check_a351da003a05_13.conduct = .no) ∧
    (review check_a351da003a05_13 e = absent check_a351da003a05_13.mode ↔ eligible check_a351da003a05_13 e ∧
      e.confirms check_a351da003a05_13.conduct = .no ∧ e.refutes check_a351da003a05_13.conduct = .yes) ∧
    (review check_a351da003a05_13 e = .conflict ↔ eligible check_a351da003a05_13 e ∧
      e.confirms check_a351da003a05_13.conduct = .yes ∧ e.refutes check_a351da003a05_13.conduct = .yes) :=
  outcomes check_a351da003a05_13 e
example : tests check_a351da003a05_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第十八条（节选）　编制街区改造方案应当因地制宜，注重文明传承、文化延续，保留街区肌理和风貌，体现街区的建筑、历史、文化和经营特色。
应为事项正反记录核对
-/
def check_a351da003a05_18 : Rule :=
  ⟨"编制街区改造方案", .duty, "因地制宜，注重文明传承、文化延续，保留街区肌理和风貌，体现街区的建筑、历史、文化和经营特色"⟩
theorem rule_a351da003a05_18 (e : Evidence) :
    (review check_a351da003a05_18 e = present check_a351da003a05_18.mode ↔ eligible check_a351da003a05_18 e ∧
      e.confirms check_a351da003a05_18.conduct = .yes ∧ e.refutes check_a351da003a05_18.conduct = .no) ∧
    (review check_a351da003a05_18 e = absent check_a351da003a05_18.mode ↔ eligible check_a351da003a05_18 e ∧
      e.confirms check_a351da003a05_18.conduct = .no ∧ e.refutes check_a351da003a05_18.conduct = .yes) ∧
    (review check_a351da003a05_18 e = .conflict ↔ eligible check_a351da003a05_18 e ∧
      e.confirms check_a351da003a05_18.conduct = .yes ∧ e.refutes check_a351da003a05_18.conduct = .yes) :=
  outcomes check_a351da003a05_18 e
example : tests check_a351da003a05_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第十一条（节选）　对用水量达到或者超过规划期用水控制指标、年度用水控制指标的区域，取水许可审批部门应当暂停或者停止审批该区域内新建、改建、扩建建设项目的取水许可。
应为事项正反记录核对
-/
def check_96c2df1d4fe3_11 : Rule :=
  ⟨"对用水量达到或者超过规划期用水控制指标、年度用水控制指标的区域，取水许可审批部门", .duty, "暂停或者停止审批该区域内新建、改建、扩建建设项目的取水许可"⟩
theorem rule_96c2df1d4fe3_11 (e : Evidence) :
    (review check_96c2df1d4fe3_11 e = present check_96c2df1d4fe3_11.mode ↔ eligible check_96c2df1d4fe3_11 e ∧
      e.confirms check_96c2df1d4fe3_11.conduct = .yes ∧ e.refutes check_96c2df1d4fe3_11.conduct = .no) ∧
    (review check_96c2df1d4fe3_11 e = absent check_96c2df1d4fe3_11.mode ↔ eligible check_96c2df1d4fe3_11 e ∧
      e.confirms check_96c2df1d4fe3_11.conduct = .no ∧ e.refutes check_96c2df1d4fe3_11.conduct = .yes) ∧
    (review check_96c2df1d4fe3_11 e = .conflict ↔ eligible check_96c2df1d4fe3_11 e ∧
      e.confirms check_96c2df1d4fe3_11.conduct = .yes ∧ e.refutes check_96c2df1d4fe3_11.conduct = .yes) :=
  outcomes check_96c2df1d4fe3_11 e
example : tests check_96c2df1d4fe3_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
