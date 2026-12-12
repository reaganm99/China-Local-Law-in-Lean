import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第五条（节选）　市、县（区）人民政府卫生健康行政主管部门管理本行政区域内的控烟工作，其具体职责包括：（一）研究拟定控烟工作的配套政策；（二）指导、检查相关部门、行业的控烟工作；
列举前两项归类核对
-/
def check_0910a5af7287_5 : Rule :=
  ⟨"市、县（区）人民政府卫生健康行政主管部门管理本行政区域内的控烟工作，其具体职责包括", .member, "研究拟定控烟工作的配套政策", "指导、检查相关部门、行业的控烟工作"⟩
theorem rule_0910a5af7287_5 (e : Evidence) (i : Position) :
    review check_0910a5af7287_5 e i = .listed ↔
    e.applies check_0910a5af7287_5 i (words check_0910a5af7287_5 i) = .yes ∧
    e.fact check_0910a5af7287_5 i (words check_0910a5af7287_5 i) = .yes :=
  positive_iff check_0910a5af7287_5 e i
example : tests check_0910a5af7287_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第十四条（节选）　控制吸烟场所的管理者和经营者应当履行下列管理义务：（一）建立控制吸烟的管理制度，设立控制吸烟劝导员，做好控制吸烟劝导、宣传教育；（二）在控制吸烟场所的出入口处及其他明显位置设置统一发布的禁止吸烟标识和举报、投诉方式；
列举前两项分别核对
-/
def check_0910a5af7287_14 : Rule :=
  ⟨"控制吸烟场所的管理者和经营者应当履行下列管理义务", .must, "建立控制吸烟的管理制度，设立控制吸烟劝导员，做好控制吸烟劝导、宣传教育", "在控制吸烟场所的出入口处及其他明显位置设置统一发布的禁止吸烟标识和举报、投诉方式"⟩
theorem rule_0910a5af7287_14 (e : Evidence) (i : Position) :
    review check_0910a5af7287_14 e i = .fulfilled ↔
    e.applies check_0910a5af7287_14 i (words check_0910a5af7287_14 i) = .yes ∧
    e.fact check_0910a5af7287_14 i (words check_0910a5af7287_14 i) = .yes :=
  positive_iff check_0910a5af7287_14 e i
example : tests check_0910a5af7287_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第二十一条（节选）　居家社区养老服务主要包括下列内容：（一）生活照料、餐饮配送、保洁助浴、辅助出行、日间托养等日常服务；（二）健康管理、家庭照护、康复护理等健康支持服务；
列举前两项归类核对
-/
def check_e0f019f0edb5_21 : Rule :=
  ⟨"居家社区养老服务主要包括下列内容", .member, "生活照料、餐饮配送、保洁助浴、辅助出行、日间托养等日常服务", "健康管理、家庭照护、康复护理等健康支持服务"⟩
theorem rule_e0f019f0edb5_21 (e : Evidence) (i : Position) :
    review check_e0f019f0edb5_21 e i = .listed ↔
    e.applies check_e0f019f0edb5_21 i (words check_e0f019f0edb5_21 i) = .yes ∧
    e.fact check_e0f019f0edb5_21 i (words check_e0f019f0edb5_21 i) = .yes :=
  positive_iff check_e0f019f0edb5_21 e i
example : tests check_e0f019f0edb5_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第十条（节选）　市、县（区）爱卫会工作职责：（一）贯彻实施爱国卫生工作相关法律、法规、规章和政策；（二）统一规划、部署爱国卫生工作；
列举前两项归类核对
-/
def check_8633607682b5_10 : Rule :=
  ⟨"市、县（区）爱卫会工作职责", .member, "贯彻实施爱国卫生工作相关法律、法规、规章和政策", "统一规划、部署爱国卫生工作"⟩
theorem rule_8633607682b5_10 (e : Evidence) (i : Position) :
    review check_8633607682b5_10 e i = .listed ↔
    e.applies check_8633607682b5_10 i (words check_8633607682b5_10 i) = .yes ∧
    e.fact check_8633607682b5_10 i (words check_8633607682b5_10 i) = .yes :=
  positive_iff check_8633607682b5_10 e i
example : tests check_8633607682b5_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第八条（节选）　航道建设资金的来源主要包括：（一）国家和省人民政府的财政拨款和专项资金；（二）市、县（区）人民政府预算安排的航道建设资金；
列举前两项归类核对
-/
def check_4f5ac9f18c67_8 : Rule :=
  ⟨"航道建设资金的来源主要包括", .member, "国家和省人民政府的财政拨款和专项资金", "市、县（区）人民政府预算安排的航道建设资金"⟩
theorem rule_4f5ac9f18c67_8 (e : Evidence) (i : Position) :
    review check_4f5ac9f18c67_8 e i = .listed ↔
    e.applies check_4f5ac9f18c67_8 i (words check_4f5ac9f18c67_8 i) = .yes ∧
    e.fact check_4f5ac9f18c67_8 i (words check_4f5ac9f18c67_8 i) = .yes :=
  positive_iff check_4f5ac9f18c67_8 e i
example : tests check_4f5ac9f18c67_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第三十七条（节选）　在大景区内进行文体活动应当遵守以下规定：（一）文体活动组织者应当向大景区管理机构备案；（二）遵守有关活动区域、时段、音量等规定，采取有效措施，防止噪声污染；
列举前两项分别核对
-/
def check_02bf2fd9aeaf_37 : Rule :=
  ⟨"在大景区内进行文体活动应当遵守以下规定", .must, "文体活动组织者应当向大景区管理机构备案", "遵守有关活动区域、时段、音量等规定，采取有效措施，防止噪声污染"⟩
theorem rule_02bf2fd9aeaf_37 (e : Evidence) (i : Position) :
    review check_02bf2fd9aeaf_37 e i = .fulfilled ↔
    e.applies check_02bf2fd9aeaf_37 i (words check_02bf2fd9aeaf_37 i) = .yes ∧
    e.fact check_02bf2fd9aeaf_37 i (words check_02bf2fd9aeaf_37 i) = .yes :=
  positive_iff check_02bf2fd9aeaf_37 e i
example : tests check_02bf2fd9aeaf_37 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
