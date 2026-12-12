import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第十一条（节选）　市热线工作机构主要职责：（一）统一受理、分类处置全市热线事项；（二）协调、督促承办单位办理热线事项；
列举前两项归类核对
-/
def check_55188a4fd589_11 : Rule :=
  ⟨"市热线工作机构主要职责", .member, "统一受理、分类处置全市热线事项", "协调、督促承办单位办理热线事项"⟩
theorem rule_55188a4fd589_11 (e : Evidence) (i : Position) :
    review check_55188a4fd589_11 e i = .listed ↔
    e.applies check_55188a4fd589_11 i (words check_55188a4fd589_11 i) = .yes ∧
    e.fact check_55188a4fd589_11 i (words check_55188a4fd589_11 i) = .yes :=
  positive_iff check_55188a4fd589_11 e i
example : tests check_55188a4fd589_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第四条（节选）　农村成人教育主要包括：（一）扫除文盲教育；（二）政治思想教育、文明道德教育、法律知识教育、少生优育教育、社会文化和健康生活教育；
列举前两项归类核对
-/
def check_90ac9de26bfd_4 : Rule :=
  ⟨"农村成人教育主要包括", .member, "扫除文盲教育", "政治思想教育、文明道德教育、法律知识教育、少生优育教育、社会文化和健康生活教育"⟩
theorem rule_90ac9de26bfd_4 (e : Evidence) (i : Position) :
    review check_90ac9de26bfd_4 e i = .listed ↔
    e.applies check_90ac9de26bfd_4 i (words check_90ac9de26bfd_4 i) = .yes ∧
    e.fact check_90ac9de26bfd_4 i (words check_90ac9de26bfd_4 i) = .yes :=
  positive_iff check_90ac9de26bfd_4 e i
example : tests check_90ac9de26bfd_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第二十三条（节选）　历史文化名镇、历史文化名村、历史文化街区、传统风貌区和传统村落所在地的镇人民政府、街道办事处，应当按照保护规划和下列要求履行保护责任：（一）受理村（居）民对历史文化名城保护投诉和意见建议，制止危害历史文化遗产的行为，并及时报告相关行政管理部门；（二）协助有关部门确保消防、防灾等公共设施、设备的正常使用；
列举前两项分别核对
-/
def check_bf198918c95b_23 : Rule :=
  ⟨"历史文化名镇、历史文化名村、历史文化街区、传统风貌区和传统村落所在地的镇人民政府、街道办事处，应当按照保护规划和下列要求履行保护责任", .must, "受理村（居）民对历史文化名城保护投诉和意见建议，制止危害历史文化遗产的行为，并及时报告相关行政管理部门", "协助有关部门确保消防、防灾等公共设施、设备的正常使用"⟩
theorem rule_bf198918c95b_23 (e : Evidence) (i : Position) :
    review check_bf198918c95b_23 e i = .fulfilled ↔
    e.applies check_bf198918c95b_23 i (words check_bf198918c95b_23 i) = .yes ∧
    e.fact check_bf198918c95b_23 i (words check_bf198918c95b_23 i) = .yes :=
  positive_iff check_bf198918c95b_23 e i
example : tests check_bf198918c95b_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第三条（节选）　本办法所称地名包括：（一）市、县（市、区）、乡（镇）、街道办事处、村、居行政区域名称；（二）居民区、自然村等居民地名称；
列举前两项归类核对
-/
def check_d29f06259dff_3 : Rule :=
  ⟨"本办法所称地名包括", .member, "市、县（市、区）、乡（镇）、街道办事处、村、居行政区域名称", "居民区、自然村等居民地名称"⟩
theorem rule_d29f06259dff_3 (e : Evidence) (i : Position) :
    review check_d29f06259dff_3 e i = .listed ↔
    e.applies check_d29f06259dff_3 i (words check_d29f06259dff_3 i) = .yes ∧
    e.fact check_d29f06259dff_3 i (words check_d29f06259dff_3 i) = .yes :=
  positive_iff check_d29f06259dff_3 e i
example : tests check_d29f06259dff_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第三十九条（节选）　城市轨道交通经营单位应当通过标识、广播、视频设备、网络等多种方式按照下列要求向乘客提供运营服务和安全应急等信息：（一）在车站醒目位置公布首末班车时间、城市轨道交通线网示意图、进出站指示、换乘指示和票价信息；（二）在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息；
列举前两项分别核对
-/
def check_43b306a64e48_39 : Rule :=
  ⟨"城市轨道交通经营单位应当通过标识、广播、视频设备、网络等多种方式按照下列要求向乘客提供运营服务和安全应急等信息", .must, "在车站醒目位置公布首末班车时间、城市轨道交通线网示意图、进出站指示、换乘指示和票价信息", "在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息"⟩
theorem rule_43b306a64e48_39 (e : Evidence) (i : Position) :
    review check_43b306a64e48_39 e i = .fulfilled ↔
    e.applies check_43b306a64e48_39 i (words check_43b306a64e48_39 i) = .yes ∧
    e.fact check_43b306a64e48_39 i (words check_43b306a64e48_39 i) = .yes :=
  positive_iff check_43b306a64e48_39 e i
example : tests check_43b306a64e48_39 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第四条（节选）　市、县（市、区）妇女儿童工作委员会负责组织、协调、指导、检查有关部门做好妇女权益保障工作，其主要职责是：（一）组织宣传男女平等基本国策以及保障妇女权益的法律、法规、规章、政策，检查、督促有关法律、法规、规章、政策的贯彻实施；（二）围绕妇女权益保障工作中的重大问题开展调查研究，参与有关保障妇女权益的法规、规章和政策的制定和修改；
列举前两项归类核对
-/
def check_579dbfe4c4c3_4 : Rule :=
  ⟨"市、县（市、区）妇女儿童工作委员会负责组织、协调、指导、检查有关部门做好妇女权益保障工作，其主要职责是", .member, "组织宣传男女平等基本国策以及保障妇女权益的法律、法规、规章、政策，检查、督促有关法律、法规、规章、政策的贯彻实施", "围绕妇女权益保障工作中的重大问题开展调查研究，参与有关保障妇女权益的法规、规章和政策的制定和修改"⟩
theorem rule_579dbfe4c4c3_4 (e : Evidence) (i : Position) :
    review check_579dbfe4c4c3_4 e i = .listed ↔
    e.applies check_579dbfe4c4c3_4 i (words check_579dbfe4c4c3_4 i) = .yes ∧
    e.fact check_579dbfe4c4c3_4 i (words check_579dbfe4c4c3_4 i) = .yes :=
  positive_iff check_579dbfe4c4c3_4 e i
example : tests check_579dbfe4c4c3_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第七十三条（节选）　业主公共收入包括：（一）利用物业管理区域内业主共有道路或者场地设置停车位收取的车位场地使用费；（二）利用电梯、车库、场地、楼体等共用部位、共用设施设备发布广告的经营性收入；
列举前两项归类核对
-/
def check_6a0924ef5b6d_73 : Rule :=
  ⟨"业主公共收入包括", .member, "利用物业管理区域内业主共有道路或者场地设置停车位收取的车位场地使用费", "利用电梯、车库、场地、楼体等共用部位、共用设施设备发布广告的经营性收入"⟩
theorem rule_6a0924ef5b6d_73 (e : Evidence) (i : Position) :
    review check_6a0924ef5b6d_73 e i = .listed ↔
    e.applies check_6a0924ef5b6d_73 i (words check_6a0924ef5b6d_73 i) = .yes ∧
    e.fact check_6a0924ef5b6d_73 i (words check_6a0924ef5b6d_73 i) = .yes :=
  positive_iff check_6a0924ef5b6d_73 e i
example : tests check_6a0924ef5b6d_73 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
