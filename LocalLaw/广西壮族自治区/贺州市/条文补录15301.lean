import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第九条（节选）　停车场的规划与建设应当以配建停车设施为主，路外公共停车设施为辅，路内停车泊位施划为补充，加强交通枢纽、学校、医院、大中型商贸场所以及公共活动场所公共停车场的规划与建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba7e7447f6be_9 : Rule :=
  ⟨"停车场的规划与建设", "停车场的规划与建设", "", "以配建停车设施为主，路外公共停车设施为辅，路内停车泊位施划为补充，加强交通枢纽、学校、医院、大中型商贸场所以及公共活动场所公共停车场的规划与建设", .duty⟩
theorem rule_ba7e7447f6be_9 (e : Evidence) :
    review check_ba7e7447f6be_9 e = outcome check_ba7e7447f6be_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba7e7447f6be_9.context = .yes ∧ e.party check_ba7e7447f6be_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba7e7447f6be_9.action = .yes ∧ qualification check_ba7e7447f6be_9 e = .yes :=
  review_iff check_ba7e7447f6be_9 e
example : tests check_ba7e7447f6be_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第二十一条（节选）　利用城市道路红线至建筑物退让道路红线之间的开放式场地设置临时停车场，其车行通道、进出口占用城市道路的，设置单位应当事先征得市公安机关交通管理部门和城市管理执法部门同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba7e7447f6be_21 : Rule :=
  ⟨"利用城市道路红线至建筑物退让道路红线之间的开放式场地设置临时停车场，其车行通道、进出口占用城市道路的", "设置单位", "事先", "征得市公安机关交通管理部门和城市管理执法部门同意", .duty⟩
theorem rule_ba7e7447f6be_21 (e : Evidence) :
    review check_ba7e7447f6be_21 e = outcome check_ba7e7447f6be_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba7e7447f6be_21.context = .yes ∧ e.party check_ba7e7447f6be_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba7e7447f6be_21.action = .yes ∧ qualification check_ba7e7447f6be_21 e = .yes :=
  review_iff check_ba7e7447f6be_21 e
example : tests check_ba7e7447f6be_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第四十四条（节选）　火车站、客运码头、轨道交通站点等交通集散地以及政府服务中心、医院、学校、商场、集贸市场、步行街、影剧院、体育场馆、展览馆等人员流动较多的场所，其管理者可以根据配建标准和交通需要合理设置非机动车专用停车场地。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba7e7447f6be_44 : Rule :=
  ⟨"火车站、客运码头、轨道交通站点等交通集散地以及政府服务中心、医院、学校、商场、集贸市场、步行街、影剧院、体育场馆、展览馆等人员流动较多的场所，其管理者", "本分句依上下文确定的适用主体", "", "根据配建标准和交通需要合理设置非机动车专用停车场地", .choice⟩
theorem rule_ba7e7447f6be_44 (e : Evidence) :
    review check_ba7e7447f6be_44 e = outcome check_ba7e7447f6be_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba7e7447f6be_44.context = .yes ∧ e.party check_ba7e7447f6be_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba7e7447f6be_44.action = .yes ∧ qualification check_ba7e7447f6be_44 e = .yes :=
  review_iff check_ba7e7447f6be_44 e
example : tests check_ba7e7447f6be_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第二十五条（节选）　历史文化街区保护范围内的灯箱、条幅、广告牌匾、泛光照明、电子显示屏、空调外机、遮雨（阳）篷等户外设施，应当按照历史文化街区户外设施专项规划或者技术规范设置，与历史文化街区的传统风貌相协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cea88217bc4f_25 : Rule :=
  ⟨"历史文化街区保护范围内的灯箱、条幅、广告牌匾、泛光照明、电子显示屏、空调外机、遮雨（阳）篷等户外设施，", "本分句依上下文确定的适用主体", "", "按照历史文化街区户外设施专项规划或者技术规范设置，与历史文化街区的传统风貌相协调", .duty⟩
theorem rule_cea88217bc4f_25 (e : Evidence) :
    review check_cea88217bc4f_25 e = outcome check_cea88217bc4f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_cea88217bc4f_25.context = .yes ∧ e.party check_cea88217bc4f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cea88217bc4f_25.action = .yes ∧ qualification check_cea88217bc4f_25 e = .yes :=
  review_iff check_cea88217bc4f_25 e
example : tests check_cea88217bc4f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第十九条（节选）　犬只收容救助场所对收容的流浪犬只，能够查明养犬人身份信息的，应当通知养犬人在五个工作日内认领；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_70207eab974d_19 : Rule :=
  ⟨"犬只收容救助场所对收容的流浪犬只，能够查明养犬人身份信息的，", "本分句依上下文确定的适用主体", "", "通知养犬人在五个工作日内认领", .duty⟩
theorem rule_70207eab974d_19 (e : Evidence) :
    review check_70207eab974d_19 e = outcome check_70207eab974d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_70207eab974d_19.context = .yes ∧ e.party check_70207eab974d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70207eab974d_19.action = .yes ∧ qualification check_70207eab974d_19 e = .yes :=
  review_iff check_70207eab974d_19 e
example : tests check_70207eab974d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第十五条（节选）　市、县（区）人民政府应当组织协调实施碳酸钙产业科技成果转化，建立创新成果转化示范服务体系，推进重大创新技术、产品和服务的示范应用与推广。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_611785c54e3e_15 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "组织协调实施碳酸钙产业科技成果转化，建立创新成果转化示范服务体系，推进重大创新技术、产品和服务的示范应用与推广", .duty⟩
theorem rule_611785c54e3e_15 (e : Evidence) :
    review check_611785c54e3e_15 e = outcome check_611785c54e3e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_611785c54e3e_15.context = .yes ∧ e.party check_611785c54e3e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_611785c54e3e_15.action = .yes ∧ qualification check_611785c54e3e_15 e = .yes :=
  review_iff check_611785c54e3e_15 e
example : tests check_611785c54e3e_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
