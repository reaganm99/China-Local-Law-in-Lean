import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第二十七条（节选）　2.在自贸试验区海关特殊监管区域内注册的融资租赁企业，进出口飞机、船舶、海洋工程结构物等大型设备涉及跨关区的，实行海关异地委托监管；
制度和政策行动的记录与成效分核
-/
def check_4568229a5cfb_27 : Rule :=
  ⟨"2.在自贸试验区海关特殊监管区域内注册的融资租赁企业，进出口飞机、船舶、海洋工程结构物等大型设备涉及跨关区的，", ["实行"], "海关异地委托监管"⟩
theorem rule_4568229a5cfb_27 (e : Evidence) (f : String → Fact) :
    ((review check_4568229a5cfb_27 e).1 = .recorded ↔
      check_4568229a5cfb_27.verbs ≠ [] ∧ e.scope check_4568229a5cfb_27.context = .yes ∧
      e.sameSubject check_4568229a5cfb_27.subject = .yes ∧
      ∀ v ∈ check_4568229a5cfb_27.verbs, e.measure v check_4568229a5cfb_27.subject = .yes) ∧
    review check_4568229a5cfb_27 {e with outcome := f} = ((review check_4568229a5cfb_27 e).1, f check_4568229a5cfb_27.subject) :=
  ⟨recorded_iff check_4568229a5cfb_27 e, outcome_independent check_4568229a5cfb_27 e f⟩
example : tests check_4568229a5cfb_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第三十二条（节选）　4.创新知识产权保险业务，开展基金管理服务专项改革创新；
制度和政策行动的记录与成效分核
-/
def check_4568229a5cfb_32 : Rule :=
  ⟨"4.创新知识产权保险业务，", ["开展"], "基金管理服务专项改革创新"⟩
theorem rule_4568229a5cfb_32 (e : Evidence) (f : String → Fact) :
    ((review check_4568229a5cfb_32 e).1 = .recorded ↔
      check_4568229a5cfb_32.verbs ≠ [] ∧ e.scope check_4568229a5cfb_32.context = .yes ∧
      e.sameSubject check_4568229a5cfb_32.subject = .yes ∧
      ∀ v ∈ check_4568229a5cfb_32.verbs, e.measure v check_4568229a5cfb_32.subject = .yes) ∧
    review check_4568229a5cfb_32 {e with outcome := f} = ((review check_4568229a5cfb_32 e).1, f check_4568229a5cfb_32.subject) :=
  ⟨recorded_iff check_4568229a5cfb_32 e, outcome_independent check_4568229a5cfb_32 e f⟩
example : tests check_4568229a5cfb_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第五十三条（节选）　在自贸试验区内建立便捷、高效的税收服务体系，推行网上办税，提供在线纳税咨询、涉税事项办理情况查询等服务，提高税收征收管理和服务水平。
制度和政策行动的记录与成效分核
-/
def check_4568229a5cfb_53 : Rule :=
  ⟨"在自贸试验区内", ["建立"], "便捷、高效的税收服务体系，推行网上办税，提供在线纳税咨询、涉税事项办理情况查询等服务，提高税收征收管理和服务水平"⟩
theorem rule_4568229a5cfb_53 (e : Evidence) (f : String → Fact) :
    ((review check_4568229a5cfb_53 e).1 = .recorded ↔
      check_4568229a5cfb_53.verbs ≠ [] ∧ e.scope check_4568229a5cfb_53.context = .yes ∧
      e.sameSubject check_4568229a5cfb_53.subject = .yes ∧
      ∀ v ∈ check_4568229a5cfb_53.verbs, e.measure v check_4568229a5cfb_53.subject = .yes) ∧
    review check_4568229a5cfb_53 {e with outcome := f} = ((review check_4568229a5cfb_53 e).1, f check_4568229a5cfb_53.subject) :=
  ⟨recorded_iff check_4568229a5cfb_53 e, outcome_independent check_4568229a5cfb_53 e f⟩
example : tests check_4568229a5cfb_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第十二条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，为常务委员会组成人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_0328901fc30f_12 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，为常务委员会组成人员履职提供便利和服务"⟩
theorem rule_0328901fc30f_12 (e : Evidence) (f : String → Fact) :
    ((review check_0328901fc30f_12 e).1 = .recorded ↔
      check_0328901fc30f_12.verbs ≠ [] ∧ e.scope check_0328901fc30f_12.context = .yes ∧
      e.sameSubject check_0328901fc30f_12.subject = .yes ∧
      ∀ v ∈ check_0328901fc30f_12.verbs, e.measure v check_0328901fc30f_12.subject = .yes) ∧
    review check_0328901fc30f_12 {e with outcome := f} = ((review check_0328901fc30f_12 e).1, f check_0328901fc30f_12.subject) :=
  ⟨recorded_iff check_0328901fc30f_12 e, outcome_independent check_0328901fc30f_12 e f⟩
example : tests check_0328901fc30f_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第二十六条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_54d1c01650ec_26 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，为代表履职提供便利和服务"⟩
theorem rule_54d1c01650ec_26 (e : Evidence) (f : String → Fact) :
    ((review check_54d1c01650ec_26 e).1 = .recorded ↔
      check_54d1c01650ec_26.verbs ≠ [] ∧ e.scope check_54d1c01650ec_26.context = .yes ∧
      e.sameSubject check_54d1c01650ec_26.subject = .yes ∧
      ∀ v ∈ check_54d1c01650ec_26.verbs, e.measure v check_54d1c01650ec_26.subject = .yes) ∧
    review check_54d1c01650ec_26 {e with outcome := f} = ((review check_54d1c01650ec_26 e).1, f check_54d1c01650ec_26.subject) :=
  ⟨recorded_iff check_54d1c01650ec_26 e, outcome_independent check_54d1c01650ec_26 e f⟩
example : tests check_54d1c01650ec_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第四条（节选）　传承弘扬沂蒙精神坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，激励党员干部群众弘扬光荣革命传统、赓续红色血脉，强化沂蒙精神在奋力谱写中国式现代化山东篇章中的重要作用，并不断结合新的时代条件发扬光大。
制度和政策行动的记录与成效分核
-/
def check_6418edba96e6_4 : Rule :=
  ⟨"传承弘扬沂蒙精神", ["坚持"], "以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，激励党员干部群众弘扬光荣革命传统、赓续红色血脉，强化沂蒙精神在奋力谱写中国式现代化山东篇章中的重要作用，并不断结合新的时代条件发扬光大"⟩
theorem rule_6418edba96e6_4 (e : Evidence) (f : String → Fact) :
    ((review check_6418edba96e6_4 e).1 = .recorded ↔
      check_6418edba96e6_4.verbs ≠ [] ∧ e.scope check_6418edba96e6_4.context = .yes ∧
      e.sameSubject check_6418edba96e6_4.subject = .yes ∧
      ∀ v ∈ check_6418edba96e6_4.verbs, e.measure v check_6418edba96e6_4.subject = .yes) ∧
    review check_6418edba96e6_4 {e with outcome := f} = ((review check_6418edba96e6_4 e).1, f check_6418edba96e6_4.subject) :=
  ⟨recorded_iff check_6418edba96e6_4 e, outcome_independent check_6418edba96e6_4 e f⟩
example : tests check_6418edba96e6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第五条（节选）　传承弘扬沂蒙精神坚持中国共产党的领导，健全统一领导、齐抓共管、各方参与、共同推进的工作格局，推动沂蒙精神的研究阐发、宣传教育、传播交流和实践养成。
制度和政策行动的记录与成效分核
-/
def check_6418edba96e6_5 : Rule :=
  ⟨"传承弘扬沂蒙精神", ["坚持"], "中国共产党的领导，健全统一领导、齐抓共管、各方参与、共同推进的工作格局，推动沂蒙精神的研究阐发、宣传教育、传播交流和实践养成"⟩
theorem rule_6418edba96e6_5 (e : Evidence) (f : String → Fact) :
    ((review check_6418edba96e6_5 e).1 = .recorded ↔
      check_6418edba96e6_5.verbs ≠ [] ∧ e.scope check_6418edba96e6_5.context = .yes ∧
      e.sameSubject check_6418edba96e6_5.subject = .yes ∧
      ∀ v ∈ check_6418edba96e6_5.verbs, e.measure v check_6418edba96e6_5.subject = .yes) ∧
    review check_6418edba96e6_5 {e with outcome := f} = ((review check_6418edba96e6_5 e).1, f check_6418edba96e6_5.subject) :=
  ⟨recorded_iff check_6418edba96e6_5 e, outcome_independent check_6418edba96e6_5 e f⟩
example : tests check_6418edba96e6_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第十八条（节选）　完善治理机制，严格落实主体责任，推进采煤塌陷地综合治理。
制度和政策行动的记录与成效分核
-/
def check_00050e7e710a_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "治理机制，严格落实主体责任，推进采煤塌陷地综合治理"⟩
theorem rule_00050e7e710a_18 (e : Evidence) (f : String → Fact) :
    ((review check_00050e7e710a_18 e).1 = .recorded ↔
      check_00050e7e710a_18.verbs ≠ [] ∧ e.scope check_00050e7e710a_18.context = .yes ∧
      e.sameSubject check_00050e7e710a_18.subject = .yes ∧
      ∀ v ∈ check_00050e7e710a_18.verbs, e.measure v check_00050e7e710a_18.subject = .yes) ∧
    review check_00050e7e710a_18 {e with outcome := f} = ((review check_00050e7e710a_18 e).1, f check_00050e7e710a_18.subject) :=
  ⟨recorded_iff check_00050e7e710a_18 e, outcome_independent check_00050e7e710a_18 e f⟩
example : tests check_00050e7e710a_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第十五条（节选）　引导家长树立正确的教育观念，采取科学的方法进行家庭教育。
制度和政策行动的记录与成效分核
-/
def check_056e36bc6b07_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["引导"], "家长树立正确的教育观念，采取科学的方法进行家庭教育"⟩
theorem rule_056e36bc6b07_15 (e : Evidence) (f : String → Fact) :
    ((review check_056e36bc6b07_15 e).1 = .recorded ↔
      check_056e36bc6b07_15.verbs ≠ [] ∧ e.scope check_056e36bc6b07_15.context = .yes ∧
      e.sameSubject check_056e36bc6b07_15.subject = .yes ∧
      ∀ v ∈ check_056e36bc6b07_15.verbs, e.measure v check_056e36bc6b07_15.subject = .yes) ∧
    review check_056e36bc6b07_15 {e with outcome := f} = ((review check_056e36bc6b07_15 e).1, f check_056e36bc6b07_15.subject) :=
  ⟨recorded_iff check_056e36bc6b07_15 e, outcome_independent check_056e36bc6b07_15 e f⟩
example : tests check_056e36bc6b07_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第五条（节选）　司法鉴定机构和司法鉴定人实行统一登记制度。
制度和政策行动的记录与成效分核
-/
def check_980f8451f170_5 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人", ["实行"], "统一登记制度"⟩
theorem rule_980f8451f170_5 (e : Evidence) (f : String → Fact) :
    ((review check_980f8451f170_5 e).1 = .recorded ↔
      check_980f8451f170_5.verbs ≠ [] ∧ e.scope check_980f8451f170_5.context = .yes ∧
      e.sameSubject check_980f8451f170_5.subject = .yes ∧
      ∀ v ∈ check_980f8451f170_5.verbs, e.measure v check_980f8451f170_5.subject = .yes) ∧
    review check_980f8451f170_5 {e with outcome := f} = ((review check_980f8451f170_5 e).1, f check_980f8451f170_5.subject) :=
  ⟨recorded_iff check_980f8451f170_5 e, outcome_independent check_980f8451f170_5 e f⟩
example : tests check_980f8451f170_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第四条（节选）　开展科学试验和技术改造，推广应用科研成果和新技术，发挥示范作用；
制度和政策行动的记录与成效分核
-/
def check_da28f18c756f_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "科学试验和技术改造，推广应用科研成果和新技术，发挥示范作用"⟩
theorem rule_da28f18c756f_4 (e : Evidence) (f : String → Fact) :
    ((review check_da28f18c756f_4 e).1 = .recorded ↔
      check_da28f18c756f_4.verbs ≠ [] ∧ e.scope check_da28f18c756f_4.context = .yes ∧
      e.sameSubject check_da28f18c756f_4.subject = .yes ∧
      ∀ v ∈ check_da28f18c756f_4.verbs, e.measure v check_da28f18c756f_4.subject = .yes) ∧
    review check_da28f18c756f_4 {e with outcome := f} = ((review check_da28f18c756f_4 e).1, f check_da28f18c756f_4.subject) :=
  ⟨recorded_iff check_da28f18c756f_4 e, outcome_independent check_da28f18c756f_4 e f⟩
example : tests check_da28f18c756f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第三十七条（节选）　乡、民族乡、镇的人民代表大会代表在本级人民代表大会闭会期间，根据统一安排，开展调研等活动；
制度和政策行动的记录与成效分核
-/
def check_23bea56af515_37 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会代表在本级人民代表大会闭会期间，根据统一安排，", ["开展"], "调研等活动"⟩
theorem rule_23bea56af515_37 (e : Evidence) (f : String → Fact) :
    ((review check_23bea56af515_37 e).1 = .recorded ↔
      check_23bea56af515_37.verbs ≠ [] ∧ e.scope check_23bea56af515_37.context = .yes ∧
      e.sameSubject check_23bea56af515_37.subject = .yes ∧
      ∀ v ∈ check_23bea56af515_37.verbs, e.measure v check_23bea56af515_37.subject = .yes) ∧
    review check_23bea56af515_37 {e with outcome := f} = ((review check_23bea56af515_37 e).1, f check_23bea56af515_37.subject) :=
  ⟨recorded_iff check_23bea56af515_37 e, outcome_independent check_23bea56af515_37 e f⟩
example : tests check_23bea56af515_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第四条（节选）　居民委员会工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
制度和政策行动的记录与成效分核
-/
def check_4af06e34dada_4 : Rule :=
  ⟨"居民委员会工作", ["坚持"], "中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合"⟩
theorem rule_4af06e34dada_4 (e : Evidence) (f : String → Fact) :
    ((review check_4af06e34dada_4 e).1 = .recorded ↔
      check_4af06e34dada_4.verbs ≠ [] ∧ e.scope check_4af06e34dada_4.context = .yes ∧
      e.sameSubject check_4af06e34dada_4.subject = .yes ∧
      ∀ v ∈ check_4af06e34dada_4.verbs, e.measure v check_4af06e34dada_4.subject = .yes) ∧
    review check_4af06e34dada_4 {e with outcome := f} = ((review check_4af06e34dada_4 e).1, f check_4af06e34dada_4.subject) :=
  ⟨recorded_iff check_4af06e34dada_4 e, outcome_independent check_4af06e34dada_4 e f⟩
example : tests check_4af06e34dada_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第四条（节选）　村民委员会工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
制度和政策行动的记录与成效分核
-/
def check_6b19ac689f38_4 : Rule :=
  ⟨"村民委员会工作", ["坚持"], "中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合"⟩
theorem rule_6b19ac689f38_4 (e : Evidence) (f : String → Fact) :
    ((review check_6b19ac689f38_4 e).1 = .recorded ↔
      check_6b19ac689f38_4.verbs ≠ [] ∧ e.scope check_6b19ac689f38_4.context = .yes ∧
      e.sameSubject check_6b19ac689f38_4.subject = .yes ∧
      ∀ v ∈ check_6b19ac689f38_4.verbs, e.measure v check_6b19ac689f38_4.subject = .yes) ∧
    review check_6b19ac689f38_4 {e with outcome := f} = ((review check_6b19ac689f38_4 e).1, f check_6b19ac689f38_4.subject) :=
  ⟨recorded_iff check_6b19ac689f38_4 e, outcome_independent check_6b19ac689f38_4 e f⟩
example : tests check_6b19ac689f38_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第二十七条（节选）　依法落实育儿假，加强对三周岁以下婴幼儿父母的科学养育指导，促进良好亲子关系的建立。
制度和政策行动的记录与成效分核
-/
def check_472da91e071c_27 : Rule :=
  ⟨"依法", ["落实"], "育儿假，加强对三周岁以下婴幼儿父母的科学养育指导，促进良好亲子关系的建立"⟩
theorem rule_472da91e071c_27 (e : Evidence) (f : String → Fact) :
    ((review check_472da91e071c_27 e).1 = .recorded ↔
      check_472da91e071c_27.verbs ≠ [] ∧ e.scope check_472da91e071c_27.context = .yes ∧
      e.sameSubject check_472da91e071c_27.subject = .yes ∧
      ∀ v ∈ check_472da91e071c_27.verbs, e.measure v check_472da91e071c_27.subject = .yes) ∧
    review check_472da91e071c_27 {e with outcome := f} = ((review check_472da91e071c_27 e).1, f check_472da91e071c_27.subject) :=
  ⟨recorded_iff check_472da91e071c_27 e, outcome_independent check_472da91e071c_27 e f⟩
example : tests check_472da91e071c_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第三十七条（节选）　居民委员会、村民委员会依托城乡社区公共服务设施，设立社区家长学校、村家长学校等家庭教育指导服务站点，开展家庭教育实践活动，配合家庭教育指导机构组织面向居民、村民的家庭教育知识宣传，为未成年人的父母或者其他监护人提供家庭教育指导服务。
制度和政策行动的记录与成效分核
-/
def check_472da91e071c_37 : Rule :=
  ⟨"居民委员会、村民委员会依托城乡社区公共服务设施，", ["设立"], "社区家长学校、村家长学校等家庭教育指导服务站点，开展家庭教育实践活动，配合家庭教育指导机构组织面向居民、村民的家庭教育知识宣传，为未成年人的父母或者其他监护人提供家庭教育指导服务"⟩
theorem rule_472da91e071c_37 (e : Evidence) (f : String → Fact) :
    ((review check_472da91e071c_37 e).1 = .recorded ↔
      check_472da91e071c_37.verbs ≠ [] ∧ e.scope check_472da91e071c_37.context = .yes ∧
      e.sameSubject check_472da91e071c_37.subject = .yes ∧
      ∀ v ∈ check_472da91e071c_37.verbs, e.measure v check_472da91e071c_37.subject = .yes) ∧
    review check_472da91e071c_37 {e with outcome := f} = ((review check_472da91e071c_37 e).1, f check_472da91e071c_37.subject) :=
  ⟨recorded_iff check_472da91e071c_37 e, outcome_independent check_472da91e071c_37 e f⟩
example : tests check_472da91e071c_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第十一条（节选）　对接京津冀协同发展等国家重大区域战略，建立区域协调发展新机制，推动形成全面开放新格局。
制度和政策行动的记录与成效分核
-/
def check_1de61ddd5cf9_11 : Rule :=
  ⟨"对接京津冀协同发展等国家重大区域战略，", ["建立"], "区域协调发展新机制，推动形成全面开放新格局"⟩
theorem rule_1de61ddd5cf9_11 (e : Evidence) (f : String → Fact) :
    ((review check_1de61ddd5cf9_11 e).1 = .recorded ↔
      check_1de61ddd5cf9_11.verbs ≠ [] ∧ e.scope check_1de61ddd5cf9_11.context = .yes ∧
      e.sameSubject check_1de61ddd5cf9_11.subject = .yes ∧
      ∀ v ∈ check_1de61ddd5cf9_11.verbs, e.measure v check_1de61ddd5cf9_11.subject = .yes) ∧
    review check_1de61ddd5cf9_11 {e with outcome := f} = ((review check_1de61ddd5cf9_11 e).1, f check_1de61ddd5cf9_11.subject) :=
  ⟨recorded_iff check_1de61ddd5cf9_11 e, outcome_independent check_1de61ddd5cf9_11 e f⟩
example : tests check_1de61ddd5cf9_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第三条（节选）　沿海船舶边防治安管理工作坚持积极预防、依法管理、依靠群众、教育与处罚相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_a3551adf0959_3 : Rule :=
  ⟨"沿海船舶边防治安管理工作", ["坚持"], "积极预防、依法管理、依靠群众、教育与处罚相结合的原则"⟩
theorem rule_a3551adf0959_3 (e : Evidence) (f : String → Fact) :
    ((review check_a3551adf0959_3 e).1 = .recorded ↔
      check_a3551adf0959_3.verbs ≠ [] ∧ e.scope check_a3551adf0959_3.context = .yes ∧
      e.sameSubject check_a3551adf0959_3.subject = .yes ∧
      ∀ v ∈ check_a3551adf0959_3.verbs, e.measure v check_a3551adf0959_3.subject = .yes) ∧
    review check_a3551adf0959_3 {e with outcome := f} = ((review check_a3551adf0959_3 e).1, f check_a3551adf0959_3.subject) :=
  ⟨recorded_iff check_a3551adf0959_3 e, outcome_independent check_a3551adf0959_3 e f⟩
example : tests check_a3551adf0959_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第四条（节选）　法治宣传教育的基本任务是，贯彻全面依法治国方略，普及宪法和法律、法规、规章的基本知识，弘扬社会主义核心价值观，建设社会主义法治文化，推动科学立法、严格执法、公正司法、全民守法，推进多层次多领域依法治理。
制度和政策行动的记录与成效分核
-/
def check_4a81bc7ce7e2_4 : Rule :=
  ⟨"法治宣传教育的基本任务是，", ["贯彻"], "全面依法治国方略，普及宪法和法律、法规、规章的基本知识，弘扬社会主义核心价值观，建设社会主义法治文化，推动科学立法、严格执法、公正司法、全民守法，推进多层次多领域依法治理"⟩
theorem rule_4a81bc7ce7e2_4 (e : Evidence) (f : String → Fact) :
    ((review check_4a81bc7ce7e2_4 e).1 = .recorded ↔
      check_4a81bc7ce7e2_4.verbs ≠ [] ∧ e.scope check_4a81bc7ce7e2_4.context = .yes ∧
      e.sameSubject check_4a81bc7ce7e2_4.subject = .yes ∧
      ∀ v ∈ check_4a81bc7ce7e2_4.verbs, e.measure v check_4a81bc7ce7e2_4.subject = .yes) ∧
    review check_4a81bc7ce7e2_4 {e with outcome := f} = ((review check_4a81bc7ce7e2_4 e).1, f check_4a81bc7ce7e2_4.subject) :=
  ⟨recorded_iff check_4a81bc7ce7e2_4 e, outcome_independent check_4a81bc7ce7e2_4 e f⟩
example : tests check_4a81bc7ce7e2_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第三条（节选）　生活垃圾管理遵循政府推动、全民参与、城乡统筹、因地制宜和减量化、资源化、无害化的原则。
制度和政策行动的记录与成效分核
-/
def check_199caf521fb5_3 : Rule :=
  ⟨"生活垃圾管理", ["遵循"], "政府推动、全民参与、城乡统筹、因地制宜和减量化、资源化、无害化的原则"⟩
theorem rule_199caf521fb5_3 (e : Evidence) (f : String → Fact) :
    ((review check_199caf521fb5_3 e).1 = .recorded ↔
      check_199caf521fb5_3.verbs ≠ [] ∧ e.scope check_199caf521fb5_3.context = .yes ∧
      e.sameSubject check_199caf521fb5_3.subject = .yes ∧
      ∀ v ∈ check_199caf521fb5_3.verbs, e.measure v check_199caf521fb5_3.subject = .yes) ∧
    review check_199caf521fb5_3 {e with outcome := f} = ((review check_199caf521fb5_3 e).1, f check_199caf521fb5_3.subject) :=
  ⟨recorded_iff check_199caf521fb5_3 e, outcome_independent check_199caf521fb5_3 e f⟩
example : tests check_199caf521fb5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第四条（节选）　禁毒工作实行预防为主，综合治理，禁种、禁制、禁贩、禁吸并举，教育与惩治相结合的方针。
制度和政策行动的记录与成效分核
-/
def check_6858842852fa_4 : Rule :=
  ⟨"禁毒工作", ["实行"], "预防为主，综合治理，禁种、禁制、禁贩、禁吸并举，教育与惩治相结合的方针"⟩
theorem rule_6858842852fa_4 (e : Evidence) (f : String → Fact) :
    ((review check_6858842852fa_4 e).1 = .recorded ↔
      check_6858842852fa_4.verbs ≠ [] ∧ e.scope check_6858842852fa_4.context = .yes ∧
      e.sameSubject check_6858842852fa_4.subject = .yes ∧
      ∀ v ∈ check_6858842852fa_4.verbs, e.measure v check_6858842852fa_4.subject = .yes) ∧
    review check_6858842852fa_4 {e with outcome := f} = ((review check_6858842852fa_4 e).1, f check_6858842852fa_4.subject) :=
  ⟨recorded_iff check_6858842852fa_4 e, outcome_independent check_6858842852fa_4 e f⟩
example : tests check_6858842852fa_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第三条（节选）　精神卫生工作坚持预防为主，遵循预防、治疗和康复相结合的原则，实行政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的综合管理机制。
制度和政策行动的记录与成效分核
-/
def check_2ea357cf28ea_3 : Rule :=
  ⟨"精神卫生工作", ["坚持"], "预防为主，遵循预防、治疗和康复相结合的原则，实行政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的综合管理机制"⟩
theorem rule_2ea357cf28ea_3 (e : Evidence) (f : String → Fact) :
    ((review check_2ea357cf28ea_3 e).1 = .recorded ↔
      check_2ea357cf28ea_3.verbs ≠ [] ∧ e.scope check_2ea357cf28ea_3.context = .yes ∧
      e.sameSubject check_2ea357cf28ea_3.subject = .yes ∧
      ∀ v ∈ check_2ea357cf28ea_3.verbs, e.measure v check_2ea357cf28ea_3.subject = .yes) ∧
    review check_2ea357cf28ea_3 {e with outcome := f} = ((review check_2ea357cf28ea_3 e).1, f check_2ea357cf28ea_3.subject) :=
  ⟨recorded_iff check_2ea357cf28ea_3 e, outcome_independent check_2ea357cf28ea_3 e f⟩
example : tests check_2ea357cf28ea_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第五条（节选）　保障老年人的合法权益遵循政府主导、社会参与、全民关怀的原则。
制度和政策行动的记录与成效分核
-/
def check_e3e16226b9ab_5 : Rule :=
  ⟨"保障老年人的合法权益", ["遵循"], "政府主导、社会参与、全民关怀的原则"⟩
theorem rule_e3e16226b9ab_5 (e : Evidence) (f : String → Fact) :
    ((review check_e3e16226b9ab_5 e).1 = .recorded ↔
      check_e3e16226b9ab_5.verbs ≠ [] ∧ e.scope check_e3e16226b9ab_5.context = .yes ∧
      e.sameSubject check_e3e16226b9ab_5.subject = .yes ∧
      ∀ v ∈ check_e3e16226b9ab_5.verbs, e.measure v check_e3e16226b9ab_5.subject = .yes) ∧
    review check_e3e16226b9ab_5 {e with outcome := f} = ((review check_e3e16226b9ab_5 e).1, f check_e3e16226b9ab_5.subject) :=
  ⟨recorded_iff check_e3e16226b9ab_5 e, outcome_independent check_e3e16226b9ab_5 e f⟩
example : tests check_e3e16226b9ab_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第九条（节选）　对用水达到一定规模的单位实行计划用水管理。
制度和政策行动的记录与成效分核
-/
def check_227739402b9a_9 : Rule :=
  ⟨"对用水达到一定规模的单位", ["实行"], "计划用水管理"⟩
theorem rule_227739402b9a_9 (e : Evidence) (f : String → Fact) :
    ((review check_227739402b9a_9 e).1 = .recorded ↔
      check_227739402b9a_9.verbs ≠ [] ∧ e.scope check_227739402b9a_9.context = .yes ∧
      e.sameSubject check_227739402b9a_9.subject = .yes ∧
      ∀ v ∈ check_227739402b9a_9.verbs, e.measure v check_227739402b9a_9.subject = .yes) ∧
    review check_227739402b9a_9 {e with outcome := f} = ((review check_227739402b9a_9 e).1, f check_227739402b9a_9.subject) :=
  ⟨recorded_iff check_227739402b9a_9 e, outcome_independent check_227739402b9a_9 e f⟩
example : tests check_227739402b9a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第四条（节选）　对见义勇为人员的奖励和保护实行政府主导与全社会参与相结合，精神鼓励与物质奖励相结合，抚恤优待与社会保障相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_0e08a8f891a9_4 : Rule :=
  ⟨"对见义勇为人员的奖励和保护", ["实行"], "政府主导与全社会参与相结合，精神鼓励与物质奖励相结合，抚恤优待与社会保障相结合的原则"⟩
theorem rule_0e08a8f891a9_4 (e : Evidence) (f : String → Fact) :
    ((review check_0e08a8f891a9_4 e).1 = .recorded ↔
      check_0e08a8f891a9_4.verbs ≠ [] ∧ e.scope check_0e08a8f891a9_4.context = .yes ∧
      e.sameSubject check_0e08a8f891a9_4.subject = .yes ∧
      ∀ v ∈ check_0e08a8f891a9_4.verbs, e.measure v check_0e08a8f891a9_4.subject = .yes) ∧
    review check_0e08a8f891a9_4 {e with outcome := f} = ((review check_0e08a8f891a9_4 e).1, f check_0e08a8f891a9_4.subject) :=
  ⟨recorded_iff check_0e08a8f891a9_4 e, outcome_independent check_0e08a8f891a9_4 e f⟩
example : tests check_0e08a8f891a9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第九条（节选）　对从事道路运输经营的驾驶员、道路危险货物运输押运员等道路运输经营从业人员实行从业资格制度。
制度和政策行动的记录与成效分核
-/
def check_9086c9792e3b_9 : Rule :=
  ⟨"对从事道路运输经营的驾驶员、道路危险货物运输押运员等道路运输经营从业人员", ["实行"], "从业资格制度"⟩
theorem rule_9086c9792e3b_9 (e : Evidence) (f : String → Fact) :
    ((review check_9086c9792e3b_9 e).1 = .recorded ↔
      check_9086c9792e3b_9.verbs ≠ [] ∧ e.scope check_9086c9792e3b_9.context = .yes ∧
      e.sameSubject check_9086c9792e3b_9.subject = .yes ∧
      ∀ v ∈ check_9086c9792e3b_9.verbs, e.measure v check_9086c9792e3b_9.subject = .yes) ∧
    review check_9086c9792e3b_9 {e with outcome := f} = ((review check_9086c9792e3b_9 e).1, f check_9086c9792e3b_9.subject) :=
  ⟨recorded_iff check_9086c9792e3b_9 e, outcome_independent check_9086c9792e3b_9 e f⟩
example : tests check_9086c9792e3b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第三十七条（节选）　长岛试验区实行财政单独核算，对区内省市分享的税收，依法通过转移支付方式予以补助。
制度和政策行动的记录与成效分核
-/
def check_14f0b1457cd0_37 : Rule :=
  ⟨"长岛试验区", ["实行"], "财政单独核算，对区内省市分享的税收，依法通过转移支付方式予以补助"⟩
theorem rule_14f0b1457cd0_37 (e : Evidence) (f : String → Fact) :
    ((review check_14f0b1457cd0_37 e).1 = .recorded ↔
      check_14f0b1457cd0_37.verbs ≠ [] ∧ e.scope check_14f0b1457cd0_37.context = .yes ∧
      e.sameSubject check_14f0b1457cd0_37.subject = .yes ∧
      ∀ v ∈ check_14f0b1457cd0_37.verbs, e.measure v check_14f0b1457cd0_37.subject = .yes) ∧
    review check_14f0b1457cd0_37 {e with outcome := f} = ((review check_14f0b1457cd0_37 e).1, f check_14f0b1457cd0_37.subject) :=
  ⟨recorded_iff check_14f0b1457cd0_37 e, outcome_independent check_14f0b1457cd0_37 e f⟩
example : tests check_14f0b1457cd0_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第十六条（节选）　保税港区实行口岸联合监管协调制度。
制度和政策行动的记录与成效分核
-/
def check_39e54b726faf_16 : Rule :=
  ⟨"保税港区", ["实行"], "口岸联合监管协调制度"⟩
theorem rule_39e54b726faf_16 (e : Evidence) (f : String → Fact) :
    ((review check_39e54b726faf_16 e).1 = .recorded ↔
      check_39e54b726faf_16.verbs ≠ [] ∧ e.scope check_39e54b726faf_16.context = .yes ∧
      e.sameSubject check_39e54b726faf_16.subject = .yes ∧
      ∀ v ∈ check_39e54b726faf_16.verbs, e.measure v check_39e54b726faf_16.subject = .yes) ∧
    review check_39e54b726faf_16 {e with outcome := f} = ((review check_39e54b726faf_16 e).1, f check_39e54b726faf_16.subject) :=
  ⟨recorded_iff check_39e54b726faf_16 e, outcome_independent check_39e54b726faf_16 e f⟩
example : tests check_39e54b726faf_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第九条（节选）　本省建立健全部门配合、基层联动、社会支持、公众参与的预防未成年人犯罪工作协同支持体系，提高预防未成年人犯罪工作的专业化、社会化、智能化水平。
制度和政策行动的记录与成效分核
-/
def check_0384efc776c0_9 : Rule :=
  ⟨"本省", ["建立健全"], "部门配合、基层联动、社会支持、公众参与的预防未成年人犯罪工作协同支持体系，提高预防未成年人犯罪工作的专业化、社会化、智能化水平"⟩
theorem rule_0384efc776c0_9 (e : Evidence) (f : String → Fact) :
    ((review check_0384efc776c0_9 e).1 = .recorded ↔
      check_0384efc776c0_9.verbs ≠ [] ∧ e.scope check_0384efc776c0_9.context = .yes ∧
      e.sameSubject check_0384efc776c0_9.subject = .yes ∧
      ∀ v ∈ check_0384efc776c0_9.verbs, e.measure v check_0384efc776c0_9.subject = .yes) ∧
    review check_0384efc776c0_9 {e with outcome := f} = ((review check_0384efc776c0_9 e).1, f check_0384efc776c0_9.subject) :=
  ⟨recorded_iff check_0384efc776c0_9 e, outcome_independent check_0384efc776c0_9 e f⟩
example : tests check_0384efc776c0_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第三条（节选）　黄河防汛工作实行安全第一、常备不懈、以防为主、全力抢险的方针，遵循团结协作和局部利益服从全局利益的原则。
制度和政策行动的记录与成效分核
-/
def check_cf0311615987_3 : Rule :=
  ⟨"黄河防汛工作", ["实行"], "安全第一、常备不懈、以防为主、全力抢险的方针，遵循团结协作和局部利益服从全局利益的原则"⟩
theorem rule_cf0311615987_3 (e : Evidence) (f : String → Fact) :
    ((review check_cf0311615987_3 e).1 = .recorded ↔
      check_cf0311615987_3.verbs ≠ [] ∧ e.scope check_cf0311615987_3.context = .yes ∧
      e.sameSubject check_cf0311615987_3.subject = .yes ∧
      ∀ v ∈ check_cf0311615987_3.verbs, e.measure v check_cf0311615987_3.subject = .yes) ∧
    review check_cf0311615987_3 {e with outcome := f} = ((review check_cf0311615987_3 e).1, f check_cf0311615987_3.subject) :=
  ⟨recorded_iff check_cf0311615987_3 e, outcome_independent check_cf0311615987_3 e f⟩
example : tests check_cf0311615987_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
