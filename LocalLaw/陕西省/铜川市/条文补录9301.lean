import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第二十三条（节选）　城市建成区内的裸露地面和城乡结合部暂不开发的裸露土地，宜绿化的实施绿化，不宜绿化的实施固化、硬化、透水铺装消除裸露地面扬尘污染，并按照下列规定确定绿化、固化、硬化、透水铺装责任人：（一）国有土地由使用人或者管理人负责；（二）没有使用人或者管理人的国有土地，由县（区）人民政府负责；（三）集体土地由所有人或者使用人负责。
按项核对办理规定
-/
def check_4b13ea9cd0e2_23 : Rule :=
  ⟨"城市建成区内的裸露地面和城乡结合部暂不开发的裸露土地，宜绿化的实施绿化，不宜绿化的实施固化、硬化、透水铺装消除裸露地面扬尘污染，并按照下列规定确定绿化、固化、硬化、透水铺装责任人：", .standard, ["国有土地由使用人或者管理人负责", "没有使用人或者管理人的国有土地，由县（区）人民政府负责", "集体土地由所有人或者使用人负责"]⟩
theorem rule_4b13ea9cd0e2_23 (i : Nat) (e : Evidence) :
    review check_4b13ea9cd0e2_23 i e = positive check_4b13ea9cd0e2_23.mode ↔
    e.scope check_4b13ea9cd0e2_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b13ea9cd0e2_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4b13ea9cd0e2_23 i e
example : tests check_4b13ea9cd0e2_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第二十二条（节选）　倡导下列家庭文明行为：（一）培育、传承和弘扬良好家风家训；（二）尊敬长辈，关爱老人；（三）夫妻和睦，勤俭持家；（四）兄弟姐妹友爱、互助；（五）关心爱护未成年人，教育其养成文明行为习惯。
按项核对政策支持
-/
def check_f20c5e627f87_22 : Rule :=
  ⟨"倡导下列家庭文明行为：", .support, ["培育、传承和弘扬良好家风家训", "尊敬长辈，关爱老人", "夫妻和睦，勤俭持家", "兄弟姐妹友爱、互助", "关心爱护未成年人，教育其养成文明行为习惯"]⟩
theorem rule_f20c5e627f87_22 (i : Nat) (e : Evidence) :
    review check_f20c5e627f87_22 i e = positive check_f20c5e627f87_22.mode ↔
    e.scope check_f20c5e627f87_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f20c5e627f87_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f20c5e627f87_22 i e
example : tests check_f20c5e627f87_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第十二条（节选）　新建、改建、扩建项目应当将海绵城市建设要求落实到立项、规划、建设、验收、管理全过程，并按照下列规定配套建设海绵城市设施：（一）建筑与住宅小区按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力；（二）公园和绿地采取低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间；（三）道路、广场和停车场改变雨水快排、直排方式，增强绿色空间对雨水的消纳功能；（四）城市排水防涝工程实施雨污分流，科学布局雨水调蓄利用设施，因地制宜建设行泄通道，提高内涝防治水平；（五）城市坑塘、河湖、湿地等水体治理注重恢复和保护水系的自然连通，增强水体流动性，提高雨洪径流的调蓄调配能力；（六）公共服务设施减少硬质铺装面积，根据需要配套建设雨水收集利用设施；（七）工矿、企业厂区因地制宜建设雨水收集、净化、蓄存和利用设施；（八）其他建设项目应当结合项目特点配套建设海绵城市设施。
按项核对办理要求
-/
def check_68bf4bd9a833_12 : Rule :=
  ⟨"新建、改建、扩建项目应当将海绵城市建设要求落实到立项、规划、建设、验收、管理全过程，并按照下列规定配套建设海绵城市设施：", .duty, ["建筑与住宅小区按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力", "公园和绿地采取低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间", "道路、广场和停车场改变雨水快排、直排方式，增强绿色空间对雨水的消纳功能", "城市排水防涝工程实施雨污分流，科学布局雨水调蓄利用设施，因地制宜建设行泄通道，提高内涝防治水平", "城市坑塘、河湖、湿地等水体治理注重恢复和保护水系的自然连通，增强水体流动性，提高雨洪径流的调蓄调配能力", "公共服务设施减少硬质铺装面积，根据需要配套建设雨水收集利用设施", "工矿、企业厂区因地制宜建设雨水收集、净化、蓄存和利用设施", "其他建设项目应当结合项目特点配套建设海绵城市设施"]⟩
theorem rule_68bf4bd9a833_12 (i : Nat) (e : Evidence) :
    review check_68bf4bd9a833_12 i e = positive check_68bf4bd9a833_12.mode ↔
    e.scope check_68bf4bd9a833_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68bf4bd9a833_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_68bf4bd9a833_12 i e
example : tests check_68bf4bd9a833_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第四十条（节选）　生活垃圾应当按照以下方式进行资源化、无害化处理：（一）可回收物应当进行分拣，由再生资源回收企业或者综合利用企业采用资源化回收利用方式进行处理；（二）有害垃圾采取高温热解、化学分解等方式处理；（三）厨余垃圾采取资源化利用或者堆肥、高压脱水后焚烧等方式处理；（四）其他垃圾采用焚烧或者卫生填埋等方式进行处理。
按项核对办理要求
-/
def check_b3e9e3a88205_40 : Rule :=
  ⟨"生活垃圾应当按照以下方式进行资源化、无害化处理：", .duty, ["可回收物应当进行分拣，由再生资源回收企业或者综合利用企业采用资源化回收利用方式进行处理", "有害垃圾采取高温热解、化学分解等方式处理", "厨余垃圾采取资源化利用或者堆肥、高压脱水后焚烧等方式处理", "其他垃圾采用焚烧或者卫生填埋等方式进行处理"]⟩
theorem rule_b3e9e3a88205_40 (i : Nat) (e : Evidence) :
    review check_b3e9e3a88205_40 i e = positive check_b3e9e3a88205_40.mode ↔
    e.scope check_b3e9e3a88205_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3e9e3a88205_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3e9e3a88205_40 i e
example : tests check_b3e9e3a88205_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
