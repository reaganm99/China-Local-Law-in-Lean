import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第四条（节选）　市、县人民政府公共资源交易监督管理机构，对本行政区域内的公共资源交易实行统一监督管理，做好下列工作：（一）依照法律、法规，制定公共资源交易的工作程序和管理制度；（二）对公共资源进场交易项目的交易过程实施监督；（三）设置专家库监管终端，具体负责专家履职监督管理工作；（四）依法对公共资源交易中的代理行为实行监督管理；（五）受理公共资源交易投诉，依法查处公共资源交易中的违法行为；（六）会同有关主管部门对公共资源交易中的分包、转包和其他履约行为进行监督；（七）法律、法规规定的其他职责。
按项核对列明工作
-/
def check_ce3e65f7da7d_4 : Rule :=
  ⟨"市、县人民政府公共资源交易监督管理机构，对本行政区域内的公共资源交易实行统一监督管理，做好下列工作：", .task, ["依照法律、法规，制定公共资源交易的工作程序和管理制度", "对公共资源进场交易项目的交易过程实施监督", "设置专家库监管终端，具体负责专家履职监督管理工作", "依法对公共资源交易中的代理行为实行监督管理", "受理公共资源交易投诉，依法查处公共资源交易中的违法行为", "会同有关主管部门对公共资源交易中的分包、转包和其他履约行为进行监督", "法律、法规规定的其他职责"]⟩
theorem rule_ce3e65f7da7d_4 (i : Nat) (e : Evidence) :
    review check_ce3e65f7da7d_4 i e = positive check_ce3e65f7da7d_4.mode ↔
    e.scope check_ce3e65f7da7d_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce3e65f7da7d_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ce3e65f7da7d_4 i e
example : tests check_ce3e65f7da7d_4 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第八条（节选）　下列项目应当列入公共资源交易目录：（一）依法应当招标的工程建设项目；（二）政府采购项目；（三）国有产权、股权交易项目；（四）国有建设用地使用权出让项目；（五）特许经营项目，经营性户外广告使用权或者租赁项目；（六）行政、事业单位资产租赁项目；（七）排污权等环境资源交易项目；（八）其他应当列入目录的交易项目。
按项核对办理要求
-/
def check_ce3e65f7da7d_8 : Rule :=
  ⟨"下列项目应当列入公共资源交易目录：", .duty, ["依法应当招标的工程建设项目", "政府采购项目", "国有产权、股权交易项目", "国有建设用地使用权出让项目", "特许经营项目，经营性户外广告使用权或者租赁项目", "行政、事业单位资产租赁项目", "排污权等环境资源交易项目", "其他应当列入目录的交易项目"]⟩
theorem rule_ce3e65f7da7d_8 (i : Nat) (e : Evidence) :
    review check_ce3e65f7da7d_8 i e = positive check_ce3e65f7da7d_8.mode ↔
    e.scope check_ce3e65f7da7d_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce3e65f7da7d_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ce3e65f7da7d_8 i e
example : tests check_ce3e65f7da7d_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第七条（节选）　餐饮服务经营者应当采取下列措施，防止餐饮浪费：（一）根据消费者需求提供半份、小份等不同规格、不同分量的菜品、主食；（二）在醒目位置张贴或者摆放反餐饮浪费标识，主动提醒消费者按需适量点餐；（三）提示消费者餐后打包剩余饭菜，提供打包服务；（四）法律、法规规定的其他应当采取的措施。
按项核对办理要求
-/
def check_6d7eafdbf981_7 : Rule :=
  ⟨"餐饮服务经营者应当采取下列措施，防止餐饮浪费：", .duty, ["根据消费者需求提供半份、小份等不同规格、不同分量的菜品、主食", "在醒目位置张贴或者摆放反餐饮浪费标识，主动提醒消费者按需适量点餐", "提示消费者餐后打包剩余饭菜，提供打包服务", "法律、法规规定的其他应当采取的措施"]⟩
theorem rule_6d7eafdbf981_7 (i : Nat) (e : Evidence) :
    review check_6d7eafdbf981_7 i e = positive check_6d7eafdbf981_7.mode ↔
    e.scope check_6d7eafdbf981_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6d7eafdbf981_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6d7eafdbf981_7 i e
example : tests check_6d7eafdbf981_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第九条（节选）　鼓励餐饮服务经营者采取下列反餐饮浪费措施：（一）在菜单上标注食品分量、规格等信息，为消费者提供点餐提示；（二）科学设计、推行适应不同群体的套餐；（三）提供分餐服务；（四）通过打折、积分、停车优惠等多种方式奖励节约用餐的消费者；（五）其他反餐饮浪费措施。
按项核对政策支持
-/
def check_6d7eafdbf981_9 : Rule :=
  ⟨"鼓励餐饮服务经营者采取下列反餐饮浪费措施：", .support, ["在菜单上标注食品分量、规格等信息，为消费者提供点餐提示", "科学设计、推行适应不同群体的套餐", "提供分餐服务", "通过打折、积分、停车优惠等多种方式奖励节约用餐的消费者", "其他反餐饮浪费措施"]⟩
theorem rule_6d7eafdbf981_9 (i : Nat) (e : Evidence) :
    review check_6d7eafdbf981_9 i e = positive check_6d7eafdbf981_9.mode ↔
    e.scope check_6d7eafdbf981_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6d7eafdbf981_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6d7eafdbf981_9 i e
example : tests check_6d7eafdbf981_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第二十一条（节选）　下列地名应当设置地名标志：（一）行政区域名称；（二）居民地名称；（三）城市道路名称；（四）交通、水利设施名称；（五）门牌号。
按项核对办理要求
-/
def check_d817c29c4d9b_21 : Rule :=
  ⟨"下列地名应当设置地名标志：", .duty, ["行政区域名称", "居民地名称", "城市道路名称", "交通、水利设施名称", "门牌号"]⟩
theorem rule_d817c29c4d9b_21 (i : Nat) (e : Evidence) :
    review check_d817c29c4d9b_21 i e = positive check_d817c29c4d9b_21.mode ↔
    e.scope check_d817c29c4d9b_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d817c29c4d9b_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d817c29c4d9b_21 i e
example : tests check_d817c29c4d9b_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第二十三条（节选）　下列地名标志应当按照规定位置设置：（一）居民区在其出入口设置；（二）集镇、建制村在主要道路经过处或者毗邻集镇、建制村边缘处设置；（三）城市道路在起止点、交叉口设置，间距大于三百米的在适当位置增设；（四）道路两侧建筑物的门牌号在该建筑物面向主要交通通道的明显位置设置；（五）居民区的楼幢号分别在楼房两侧墙面距地面四米处设置，门牌号在出入口醒目位置设置。
按项核对办理要求
-/
def check_d817c29c4d9b_23 : Rule :=
  ⟨"下列地名标志应当按照规定位置设置：", .duty, ["居民区在其出入口设置", "集镇、建制村在主要道路经过处或者毗邻集镇、建制村边缘处设置", "城市道路在起止点、交叉口设置，间距大于三百米的在适当位置增设", "道路两侧建筑物的门牌号在该建筑物面向主要交通通道的明显位置设置", "居民区的楼幢号分别在楼房两侧墙面距地面四米处设置，门牌号在出入口醒目位置设置"]⟩
theorem rule_d817c29c4d9b_23 (i : Nat) (e : Evidence) :
    review check_d817c29c4d9b_23 i e = positive check_d817c29c4d9b_23.mode ↔
    e.scope check_d817c29c4d9b_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d817c29c4d9b_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d817c29c4d9b_23 i e
example : tests check_d817c29c4d9b_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第十九条（节选）　城市绿化养护管理责任人按照下列规定确定：（一）政府投资建设的绿地，按照分级管理的原则，由住房和城乡建设部门负责；（二）单位或者个人投资建设的绿地，由所有权人或者使用权人负责；（三）居住区绿地由业主或者业主委托的物业服务企业等绿化养护责任主体负责；（四）工程建设项目用地范围内保留的绿地，在建设期间由建设单位负责；（五）公路、铁路、湖泊、河道、水库等用地范围内的绿地由相应管理单位负责；（六）“门前三包”责任人应当按照规定落实绿化保护责任；（七）养护管理责任交叉和养护管理责任主体不明确的绿地，由市和县、区人民政府按照有利于养护、方便管理的原则确定。
按项核对办理规定
-/
def check_108a9d5d5014_19 : Rule :=
  ⟨"城市绿化养护管理责任人按照下列规定确定：", .standard, ["政府投资建设的绿地，按照分级管理的原则，由住房和城乡建设部门负责", "单位或者个人投资建设的绿地，由所有权人或者使用权人负责", "居住区绿地由业主或者业主委托的物业服务企业等绿化养护责任主体负责", "工程建设项目用地范围内保留的绿地，在建设期间由建设单位负责", "公路、铁路、湖泊、河道、水库等用地范围内的绿地由相应管理单位负责", "“门前三包”责任人应当按照规定落实绿化保护责任", "养护管理责任交叉和养护管理责任主体不明确的绿地，由市和县、区人民政府按照有利于养护、方便管理的原则确定"]⟩
theorem rule_108a9d5d5014_19 (i : Nat) (e : Evidence) :
    review check_108a9d5d5014_19 i e = positive check_108a9d5d5014_19.mode ↔
    e.scope check_108a9d5d5014_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_108a9d5d5014_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_108a9d5d5014_19 i e
example : tests check_108a9d5d5014_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
