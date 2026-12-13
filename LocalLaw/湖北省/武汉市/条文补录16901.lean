import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第二十四条（节选）　养犬人应当依法文明养犬，不得损害社会公共利益和他人的合法权益，并遵守下列规定：（一）个人饲养的犬只不得在住所外饲养；（二）单位饲养的犬只实行圈养，不得放养；
按共同前提逐项核对前两项归属
-/
def check_c6901a439bd2_24 : Rule :=
  ⟨"养犬人应当依法文明养犬，不得损害社会公共利益和他人的合法权益，并遵守下列规定", .member, "个人饲养的犬只不得在住所外饲养", "单位饲养的犬只实行圈养，不得放养"⟩
theorem rule_c6901a439bd2_24 (e : Evidence) (i : Position) :
    review check_c6901a439bd2_24 e i = .listed ↔
    e.applies check_c6901a439bd2_24 i (words check_c6901a439bd2_24 i) = .yes ∧
    e.fact check_c6901a439bd2_24 i (words check_c6901a439bd2_24 i) = .yes :=
  positive_iff check_c6901a439bd2_24 e i
example : tests check_c6901a439bd2_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第三十条（节选）　城市园林绿化管理应当达到下列要求：（一）城市园林绿化的设计建设符合国土空间规划和相关标准、规范，注重景观、生态、游憩、防灾等功能，兼顾城市区域功能和生物多样性；（二）道路两侧的绿地、绿化隔离带布局合理，与周边环境相协调，绿地率符合国家标准；
按共同前提逐项核对前两项归属
-/
def check_3af3303b7a9b_30 : Rule :=
  ⟨"城市园林绿化管理应当达到下列要求", .member, "城市园林绿化的设计建设符合国土空间规划和相关标准、规范，注重景观、生态、游憩、防灾等功能，兼顾城市区域功能和生物多样性", "道路两侧的绿地、绿化隔离带布局合理，与周边环境相协调，绿地率符合国家标准"⟩
theorem rule_3af3303b7a9b_30 (e : Evidence) (i : Position) :
    review check_3af3303b7a9b_30 e i = .listed ↔
    e.applies check_3af3303b7a9b_30 i (words check_3af3303b7a9b_30 i) = .yes ∧
    e.fact check_3af3303b7a9b_30 i (words check_3af3303b7a9b_30 i) = .yes :=
  positive_iff check_3af3303b7a9b_30 e i
example : tests check_3af3303b7a9b_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第十一条（节选）　市、区人民政府及其有关部门应当针对残疾人特殊困难和需求，采取重点保障和特殊扶助的措施，保障残疾人基本生活：（一）对符合城乡最低生活保障条件的残疾人家庭，及时纳入最低生活保障范围，应保尽保；（二）对最低生活保障家庭中生活仍有困难的重度残疾人增发补助金；
按共同前提逐项核对前两项归属
-/
def check_088f7da97324_11 : Rule :=
  ⟨"市、区人民政府及其有关部门应当针对残疾人特殊困难和需求，采取重点保障和特殊扶助的措施，保障残疾人基本生活", .member, "对符合城乡最低生活保障条件的残疾人家庭，及时纳入最低生活保障范围，应保尽保", "对最低生活保障家庭中生活仍有困难的重度残疾人增发补助金"⟩
theorem rule_088f7da97324_11 (e : Evidence) (i : Position) :
    review check_088f7da97324_11 e i = .listed ↔
    e.applies check_088f7da97324_11 i (words check_088f7da97324_11 i) = .yes ∧
    e.fact check_088f7da97324_11 i (words check_088f7da97324_11 i) = .yes :=
  positive_iff check_088f7da97324_11 e i
example : tests check_088f7da97324_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第六条（节选）　市、区红十字会履行以下职责：（一）宣传和执行《中华人民共和国红十字会法》和有关法律、法规；（二）开展救援、救灾的相关工作，建立健全红十字应急救援体系，建设和管理相关备灾救灾设施;在自然灾害、事故灾难和公共卫生事件等突发事件中，开展紧急救援和人道救助工作；
按共同前提逐项核对前两项归属
-/
def check_40b5b63a820c_6 : Rule :=
  ⟨"市、区红十字会履行以下职责", .member, "宣传和执行《中华人民共和国红十字会法》和有关法律、法规", "开展救援、救灾的相关工作，建立健全红十字应急救援体系，建设和管理相关备灾救灾设施;在自然灾害、事故灾难和公共卫生事件等突发事件中，开展紧急救援和人道救助工作"⟩
theorem rule_40b5b63a820c_6 (e : Evidence) (i : Position) :
    review check_40b5b63a820c_6 e i = .listed ↔
    e.applies check_40b5b63a820c_6 i (words check_40b5b63a820c_6 i) = .yes ∧
    e.fact check_40b5b63a820c_6 i (words check_40b5b63a820c_6 i) = .yes :=
  positive_iff check_40b5b63a820c_6 e i
example : tests check_40b5b63a820c_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第二十四条（节选）　拒绝改正的，工会应当依法维护职工的合法权益，并可以提请市、区人民政府及其有关部门依法作出处理：（一）违章指挥、强令职工冒险作业的；（二）存在严重危害职工生命安全和身体健康隐患的；
按共同前提逐项核对前两项归属
-/
def check_045fd4103b9f_24 : Rule :=
  ⟨"拒绝改正的，工会应当依法维护职工的合法权益，并可以提请市、区人民政府及其有关部门依法作出处理", .member, "违章指挥、强令职工冒险作业的", "存在严重危害职工生命安全和身体健康隐患的"⟩
theorem rule_045fd4103b9f_24 (e : Evidence) (i : Position) :
    review check_045fd4103b9f_24 e i = .listed ↔
    e.applies check_045fd4103b9f_24 i (words check_045fd4103b9f_24 i) = .yes ∧
    e.fact check_045fd4103b9f_24 i (words check_045fd4103b9f_24 i) = .yes :=
  positive_iff check_045fd4103b9f_24 e i
example : tests check_045fd4103b9f_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第十九条（节选）　志愿服务组织和志愿者根据自身条件和志愿服务对象的需求，提供下列志愿服务：（一）敬老助残、扶弱济困、妇女儿童权益保护、法律援助；（二）邻里守望、便民服务、治安防范；
按共同前提逐项核对前两项归属
-/
def check_365b5dc7a592_19 : Rule :=
  ⟨"志愿服务组织和志愿者根据自身条件和志愿服务对象的需求，提供下列志愿服务", .member, "敬老助残、扶弱济困、妇女儿童权益保护、法律援助", "邻里守望、便民服务、治安防范"⟩
theorem rule_365b5dc7a592_19 (e : Evidence) (i : Position) :
    review check_365b5dc7a592_19 e i = .listed ↔
    e.applies check_365b5dc7a592_19 i (words check_365b5dc7a592_19 i) = .yes ∧
    e.fact check_365b5dc7a592_19 i (words check_365b5dc7a592_19 i) = .yes :=
  positive_iff check_365b5dc7a592_19 e i
example : tests check_365b5dc7a592_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第四十条（节选）　社区戒毒、社区康复按照下列方式执行：（一）在吸毒人员户籍所在地街道办事处、乡（镇）人民政府执行；（二）本市吸毒人员现居住地与户籍所在地不一致，可以在现居住地执行；
按共同前提逐项核对前两项归属
-/
def check_88dc54c14d2b_40 : Rule :=
  ⟨"社区戒毒、社区康复按照下列方式执行", .member, "在吸毒人员户籍所在地街道办事处、乡（镇）人民政府执行", "本市吸毒人员现居住地与户籍所在地不一致，可以在现居住地执行"⟩
theorem rule_88dc54c14d2b_40 (e : Evidence) (i : Position) :
    review check_88dc54c14d2b_40 e i = .listed ↔
    e.applies check_88dc54c14d2b_40 i (words check_88dc54c14d2b_40 i) = .yes ∧
    e.fact check_88dc54c14d2b_40 i (words check_88dc54c14d2b_40 i) = .yes :=
  positive_iff check_88dc54c14d2b_40 e i
example : tests check_88dc54c14d2b_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第三十三条（节选）　急救中心、急救站及其工作人员有下列行为之一的，由卫生主管部门责令改正；造成严重后果的，由其所在单位或者卫生主管部门对负有责任的主管人员和直接责任人员给予处分：（一）未执行二十四小时值班制度的；（二）未及时受理呼救信息、发出调度指令的；
按共同前提逐项核对前两项归属
-/
def check_be3d90d59304_33 : Rule :=
  ⟨"急救中心、急救站及其工作人员有下列行为之一的，由卫生主管部门责令改正；造成严重后果的，由其所在单位或者卫生主管部门对负有责任的主管人员和直接责任人员给予处分", .member, "未执行二十四小时值班制度的", "未及时受理呼救信息、发出调度指令的"⟩
theorem rule_be3d90d59304_33 (e : Evidence) (i : Position) :
    review check_be3d90d59304_33 e i = .listed ↔
    e.applies check_be3d90d59304_33 i (words check_be3d90d59304_33 i) = .yes ∧
    e.fact check_be3d90d59304_33 i (words check_be3d90d59304_33 i) = .yes :=
  positive_iff check_be3d90d59304_33 e i
example : tests check_be3d90d59304_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第三十七条（节选）　有下列行为之一，违反《中华人民共和国治安管理处罚法》的规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：（一）阻碍急救人员施救的；（二）侮辱殴打急救人员的；
按共同前提逐项核对前两项归属
-/
def check_be3d90d59304_37 : Rule :=
  ⟨"有下列行为之一，违反《中华人民共和国治安管理处罚法》的规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任", .member, "阻碍急救人员施救的", "侮辱殴打急救人员的"⟩
theorem rule_be3d90d59304_37 (e : Evidence) (i : Position) :
    review check_be3d90d59304_37 e i = .listed ↔
    e.applies check_be3d90d59304_37 i (words check_be3d90d59304_37 i) = .yes ∧
    e.fact check_be3d90d59304_37 i (words check_be3d90d59304_37 i) = .yes :=
  positive_iff check_be3d90d59304_37 e i
example : tests check_be3d90d59304_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
