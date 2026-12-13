import Std

/- 《江门市文明行为促进条例》
江门市人民代表大会常务委员会 · 索引公布日 2026-01-29，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
-/

namespace LocalLaw.«广东省».«江门市».«江门市文明行为促进条例»

/- 原文
第十四条　在维护公共卫生方面，应当遵守下列规定：
（一）维护公共场所干净、整洁，不得乱扔果皮、纸屑、烟蒂、包装袋等废弃物。
（二）保持公共厕所卫生，文明如厕，便后及时冲洗。
（三）减少垃圾产生，按规定分类投放生活垃圾。
（四）养成良好的个人卫生习惯，不得随地吐痰、便溺；咳嗽、打喷嚏时遮掩口鼻；患有传染性呼吸道疾病时佩戴口罩。
（五）突发公共卫生事件防疫期间，遵守佩戴口罩、保持社交距离等防疫规定，配合相关检验、隔离、治疗等防疫措施，如实提供有关情况。
（六）不得在禁止吸烟场所吸烟，在非禁止吸烟场所吸烟时合理避开他人，并将烟头完全熄灭后投入指定的收集容器。
（七）不得在城市市区内违规饲养家禽家畜。
（八）其他维护公共卫生的文明行为规范。
-/

/- 第六项。吸烟须在非禁烟场所且合理避开他人、彻底熄灭并投进指定容器 -/
def art14Rule (prohibited avoidOthers extinguished designatedContainer : Bool) : Bool := !prohibited && avoidOthers && extinguished && designatedContainer

theorem smoking_conduct_conditions (prohibited avoidOthers extinguished designatedContainer : Bool) : art14Rule prohibited avoidOthers extinguished designatedContainer = (!prohibited && avoidOthers && extinguished && designatedContainer) := by rfl

example : art14Rule false true true true = true := by decide
example : art14Rule false true false true = false := by decide

/- 原文
第十七条　在维护生态环境方面，应当遵守下列规定：
（一）爱护公共花草树木，不得采摘花果、攀折树枝；不得损坏绿地。
（二）保护水体环境，不得向海洋、江河、湖泊、运河、渠道、水库等水体和沿岸丢弃废弃物及违法排放水污染物。
（三）保护大气环境，不得在禁止区域内露天烧烤；不得在露天场所和垃圾收集容器内焚烧秸秆、树叶、垃圾或者其他废弃物；采取洒水、覆盖等措施防治土方作业扬尘，密闭运输易产生扬尘的物料。
（四）爱护野生动物，不得非法猎捕、交易、运输和食用野生动物。
（五）适龄公民，除丧失劳动能力者外，应当参加义务植树活动。
（六）其他维护生态环境的文明行为规范。
-/

/- 第五项。适龄公民须参加义务植树，丧失劳动能力者除外 -/
def art17Rule (citizen eligibleAge lostWorkCapacity : Bool) : Bool := citizen && eligibleAge && !lostWorkCapacity

theorem tree_planting_exception (citizen eligibleAge lostWorkCapacity : Bool) : art17Rule citizen eligibleAge lostWorkCapacity = (citizen && eligibleAge && !lostWorkCapacity) := by rfl

example : art17Rule true true false = true := by decide
example : art17Rule true true true = false := by decide

/- 原文
第十八条　在维护社区和谐方面，应当遵守下列规定：
（一）遵守社区居民公约、管理规约，配合社区工作者、物业服务企业依照有关规定开展的服务和管理工作。
（二）爱护公用设施设备。
（三）不得从建筑物中向外抛掷物品。
（四）在室内进行装修、装饰作业应当控制作业时间，开展娱乐、健身等活动，应当控制音量，避免干扰周边居民正常生活。
（五）爱护无障碍设施，保持无障碍通道和其他公共通道畅通；不得在公共通道、楼梯间、屋顶、架空层等公共空间堆放物品。
（六）不得损坏、挪用或者擅自拆除、停用消防设施、器材，不得埋压、圈占、遮挡消火栓或者占用防火间距，不得占用、堵塞、封闭疏散通道、安全出口、消防车通道。
（七）遵守电动车消防安全管理有关规定，将电动车停放在安全地点，确保充电安全；不得在建筑物内及其公共通道、电梯间、楼梯间、安全出口处等公共区域停放电动自行车、电动摩托车和电动三轮车或者为其充电。
（八）不得在阳台外、窗外悬挂物品影响城市容貌。
（九）浇花、晾晒衣物、清洗窗户、清洗阳台以及空调向室外排水等避免干扰他人。
（十）不得在公共场所上空、楼宇之间新建架空管线设施影响城市容貌。
（十一）不得圈占公共绿地种植蔬菜等农作物。
（十二）其他维护社区和谐的文明行为规范。
-/

/- 第八项。阳台外或窗外悬挂物品影响城市容貌时禁止 -/
def art18Rule (balcony window affectsAppearance : Bool) : Bool := (balcony || window) && affectsAppearance

theorem exterior_hanging_conditions (balcony window affectsAppearance : Bool) : art18Rule balcony window affectsAppearance = ((balcony || window) && affectsAppearance) := by rfl

example : art18Rule false true true = true := by decide
example : art18Rule true false false = false := by decide

/- 原文
第十九条　在文明观赏方面，自觉遵守下列规定：
（一）遵守相关制度和礼仪规范，爱护场馆设施，保持场馆清洁。
（二）参观展览会、博览会和观看文艺演出、体育比赛等，遵守活动现场秩序，不得乱丢垃圾；成年人教育、引导随行未成年人遵循参观、观看礼仪。
（三）遵守场馆关于拍照、录音、录像以及闪光灯使用的规定。
（四）观看体育比赛、文艺演出时尊重运动员、教练员、裁判员、演职人员和其他观众，文明观演、助威。
（五）其他应当遵守的文明观赏行为规范。
-/

/- 第二项成年人引导义务。参加列明类型活动的成年人应引导随行未成年人遵守礼仪 -/
def art19Rule (coveredEvent adult accompanyingMinor : Bool) : Bool := coveredEvent && adult && accompanyingMinor

theorem minor_etiquette_guidance (coveredEvent adult accompanyingMinor : Bool) : art19Rule coveredEvent adult accompanyingMinor = (coveredEvent && adult && accompanyingMinor) := by rfl

example : art19Rule true true true = true := by decide
example : art19Rule true true false = false := by decide

/- 原文
第二十条　在维护医疗秩序方面，应当遵守下列规定：
（一）文明就医，尊重医务人员，遵守各项诊疗服务制度，配合开展诊疗活动，保持诊疗场所的整洁和安静。
（二）医务人员应当遵守临床诊疗技术规范以及医学伦理规范。
（三）维护正常医疗秩序，通过合法途径处理医疗纠纷。
（四）患有传染病或者与传染病患者密切接触的，依法配合相关检验检疫、隔离治疗、健康管理等措施，如实提供有关情况。
（五）医务人员应当关心爱护、平等对待患者，尊重患者的知情权、同意权，保护患者隐私和个人信息，维护患者合法权益。
（六）其他维护医疗秩序的文明行为规范。
-/

/- 第三项。处理医疗纠纷须通过合法途径 -/
def art20Rule (medicalDispute lawfulChannel : Bool) : Bool := !medicalDispute || lawfulChannel

theorem medical_dispute_legal_channels (medicalDispute lawfulChannel : Bool) : art20Rule medicalDispute lawfulChannel = (!medicalDispute || lawfulChannel) := by rfl

example : art20Rule true true = true := by decide
example : art20Rule true false = false := by decide

/- 原文
第二十二条　在文明旅游方面，自觉遵守下列规定：
（一）尊重当地文化传统、宗教信仰、风俗习惯。
（二）爱护文物古迹以及其他历史文化遗产，不得乱刻画、张贴，不得攀爬、损坏文物，不得违反规定拍照、录像。
（三）爱护景区景点公共设施、花草树木，维护景区景点环境。
（四）遵守景区景点秩序，服从管理。
（五）旅行社和导游应当向旅游者告知旅游文明规范，讲解旅游目的地风俗习惯、宗教禁忌等注意事项，引导文明旅游。
（六）文明露营，爱护营地环境，不得随意丢弃垃圾；严格遵守防火规定，防止火灾发生。
（七）其他应当遵守的文明旅游行为规范。
-/

/- 第五项。旅行社和导游须告知规范、讲解注意事项和引导文明旅游 -/
def art22Rule (agency guide norms precautions guidance : Bool) : Bool := !(agency || guide) || (norms && precautions && guidance)

theorem tourism_briefing_duties (agency guide norms precautions guidance : Bool) : art22Rule agency guide norms precautions guidance = (!(agency || guide) || (norms && precautions && guidance)) := by rfl

example : art22Rule false true true true true = true := by decide
example : art22Rule true false true false true = false := by decide

/- 原文
第二十三条　在文明经营方面，应当遵守下列规定：
（一）诚信经营。
（二）明码标价。
（三）礼貌待客。
（四）依法依规开展广告宣传。
（五）不得强制交易。
（六）不得制作、销售假冒伪劣商品。
（七）不得违反消防技术标准要求生产、储存、运输、销售、使用、销毁易燃易爆危险品，不得在不符合消防技术标准要求的生产、储存、经营场所内居住。
（八）其他应当遵守的文明经营行为规范。
-/

/- 第一至六项。经营须诚信标价礼貌、广告合规并禁止强制交易及产销假劣品 -/
def art23Rule (honest priced courteous adsLawful forced counterfeit : Bool) : Bool := honest && priced && courteous && adsLawful && !forced && !counterfeit

theorem civil_business_conditions (honest priced courteous adsLawful forced counterfeit : Bool) : art23Rule honest priced courteous adsLawful forced counterfeit = (honest && priced && courteous && adsLawful && !forced && !counterfeit) := by rfl

example : art23Rule true true true true false false = true := by decide
example : art23Rule true true true true true false = false := by decide

/- 原文
第二十五条　在文明养犬方面，应当遵守下列规定：
（一）不得在城市市区范围内饲养危险犬。
（二）做好狂犬病免疫等防疫工作。
（三）饲养犬只不得干扰他人正常生活，不得放任犬只恐吓他人。
（四）在城市市区范围内携带犬只外出，应当用牵引带牵领或者装入笼内；为犬只佩戴口嚼或者嘴套；主动避让行人；即时清理犬只排泄的粪便；不得携带犬只进入人口密集区域。
（五）不得携带除导盲犬、扶助犬等工作犬之外的犬只乘坐公共交通工具、进入室内公共场所及设有禁止动物进入标志的室外公共场所。
（六）其他应当遵守的文明养犬行为规范。
前款规定的城市市区范围，市辖区由市人民政府划定并公布；不设区的市，由本级人民政府划定并公布。
危险犬种类认定标准，参照前款由县级以上人民政府确定并公布。
导盲犬和军犬、警犬的管理，按照国家有关规定执行。
-/

/- 第一款第五项。普通犬不得乘公交或进入列明公共场所，工作犬除外 -/
def art25Rule (working transit indoor postedOutdoor : Bool) : Bool := !working && (transit || indoor || postedOutdoor)

theorem working_dog_exception (working transit indoor postedOutdoor : Bool) : art25Rule working transit indoor postedOutdoor = (!working && (transit || indoor || postedOutdoor)) := by rfl

example : art25Rule false false true false = true := by decide
example : art25Rule true false true false = false := by decide

/- 原文
第三十五条　县级以上人民政府及有关部门应当加强对下列公共设施的规划、建设、维护和管理：
（一）交通标志、交通标线、交通信号灯、交通监控系统等交通设施。
（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位、市政消火栓、消防车通道等市政设施及指引标识。
（三）盲道、坡道、电梯、停车位等无障碍设施。
（四）公共厕所、垃圾和污水处理等环卫设施及指引标识。
（五）体育场（馆）、图书馆、文化馆、美术馆、博物馆、影剧院等公共文化设施。
（六）公园、广场等休闲娱乐设施。
（七）居住小区、街道、楼宇、门牌等地名标识。
（八）广告栏、宣传栏、文明行为提示牌等公益广告宣传设施。
（九）其他与文明行为促进有关的设施。
-/

/- 第三至六项。县级以上人民政府及有关部门应加强无障碍、环卫、公共文化及休闲设施的规划建设维护管理 -/
def selectedFacilityLifecycle
    (accessible sanitation culture leisure planning construction maintenance management : Bool) : Bool :=
  !(accessible || sanitation || culture || leisure) ||
    (planning && construction && maintenance && management)

theorem selected_facilities_require_maintenance :
    selectedFacilityLifecycle false false true false true true false true = false := by decide

example : selectedFacilityLifecycle true false false false true true true true = true := by decide
example : selectedFacilityLifecycle false true false false false true true true = false := by decide

end LocalLaw.«广东省».«江门市».«江门市文明行为促进条例»
