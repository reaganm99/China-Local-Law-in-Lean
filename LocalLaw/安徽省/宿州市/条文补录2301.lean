import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第九条（节选）　国家机关、人民团体、国有企事业单位以及其他单位的食堂应当合理搭配菜品，注重膳食平衡，并设置节约餐饮、光盘行动等标识标牌。
并列行为核对
-/
def check_a359bb679691_9 : Rule := ⟨"国家机关、人民团体、国有企事业单位以及其他单位的食堂", "合理搭配菜品，注重膳食平衡", .none, "设置节约餐饮、光盘行动等标识标牌"⟩
theorem rule_a359bb679691_9 (e : Evidence) :
    review check_a359bb679691_9 e = .met ↔ fulfilled check_a359bb679691_9 e :=
  met_iff check_a359bb679691_9 e
example : tests check_a359bb679691_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第三十二条（节选）　政府及市容治理相关部门应当对新闻媒体反映的情况和问题，及时调查核实，依法作出处理，并将调查、处理结果向社会公布。
并列行为核对
-/
def check_14f988fc7124_32 : Rule := ⟨"政府及市容治理相关部门", "对新闻媒体反映的情况和问题，及时调查核实，依法作出处理", .none, "将调查、处理结果向社会公布"⟩
theorem rule_14f988fc7124_32 (e : Evidence) :
    review check_14f988fc7124_32 e = .met ↔ fulfilled check_14f988fc7124_32 e :=
  met_iff check_14f988fc7124_32 e
example : tests check_14f988fc7124_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第三十八条（节选）　市、县（区）人民政府有关部门应当公布不文明行为投诉、举报电话、信箱等，依法及时处理投诉、举报，并将处理结果及时反馈投诉人、举报人。
并列行为核对
-/
def check_144c768c5c3d_38 : Rule := ⟨"市、县（区）人民政府有关部门", "公布不文明行为投诉、举报电话、信箱等，依法及时处理投诉、举报", .none, "将处理结果及时反馈投诉人、举报人"⟩
theorem rule_144c768c5c3d_38 (e : Evidence) :
    review check_144c768c5c3d_38 e = .met ↔ fulfilled check_144c768c5c3d_38 e :=
  met_iff check_144c768c5c3d_38 e
example : tests check_144c768c5c3d_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第二十条（节选）　市、县（区）人民政府生态环境主管部门应当按照国家《饮用水水源保护区划分技术规范》提出集中式饮用水水源保护区划定方案，本级人民政府同意后报省人民政府批准并向社会公告。
并列公开核对
-/
def check_3287b0b949c7_20 : Rule := ⟨"市、县（区）人民政府生态环境主管部门", "按照国家《饮用水水源保护区划分技术规范》提出集中式饮用水水源保护区划定方案，本级人民政府同意后报省人民政府批准", .audience "向社会", "公告"⟩
theorem rule_3287b0b949c7_20 (e : Evidence) :
    review check_3287b0b949c7_20 e = .met ↔ fulfilled check_3287b0b949c7_20 e :=
  met_iff check_3287b0b949c7_20 e
example : tests check_3287b0b949c7_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第八条（节选）　县（区）人民政府农业农村部门组织编制高标准农田建设项目初步设计文件，应当征求同级自然资源和规划、交通运输、水利、林业、电力等有关部门和单位，有关乡镇人民政府、村民委员会、经营主体和农民的意见，并在一定范围内公示。
并列行为核对
-/
def check_0245da39adc3_8 : Rule := ⟨"县（区）人民政府农业农村部门组织编制高标准农田建设项目初步设计文件，", "征求同级自然资源和规划、交通运输、水利、林业、电力等有关部门和单位，有关乡镇人民政府、村民委员会、经营主体和农民的意见", .none, "在一定范围内公示"⟩
theorem rule_0245da39adc3_8 (e : Evidence) :
    review check_0245da39adc3_8 e = .met ↔ fulfilled check_0245da39adc3_8 e :=
  met_iff check_0245da39adc3_8 e
example : tests check_0245da39adc3_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
