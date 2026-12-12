import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第十三条（节选）　县级以上人民政府及其有关部门应当在市场准入、要素配置、招标投标、政府采购、公共服务、贸易服务、涉企收费、涉企政策、金融服务、市场退出等方面持续优化营商环境，禁止设定地方保护、指定交易、隐形壁垒，禁止违法设置排除和限制竞争等条件。
层级履行核对
-/
def check_dcc6233eef38_13 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "在市场准入、要素配置、招标投标、政府采购、公共服务、贸易服务、涉企收费、涉企政策、金融服务、市场退出等方面持续优化营商环境，禁止设定地方保护、指定交易、隐形壁垒，禁止违法设置排除和限制竞争等条件"⟩
theorem rule_dcc6233eef38_13 (e : Evidence) :
    review check_dcc6233eef38_13 e = .differentLevel ↔
    (e check_dcc6233eef38_13).area = .yes ∧ ∃ k, (e check_dcc6233eef38_13).category = some k ∧
      k ∉ check_dcc6233eef38_13.named := other_level_iff check_dcc6233eef38_13 e
example : tests check_dcc6233eef38_13 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第二十条（节选）　县级以上人民政府应当统筹发展改革、经济和信息化、生态环境、住房城乡建设、水行政、农业农村、商务、文化和旅游、市场监管、邮政等部门，在生产源头、流通消费、回收处置、垃圾清理等环节建立健全不可降解塑料袋等一次性塑料制品污染全链条治理体系，加强不可降解塑料袋等一次性塑料制品的规范回收和再生利用，提升无害化处置水平。
层级履行核对
-/
def check_8ec04bb8721f_20 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "统筹发展改革、经济和信息化、生态环境、住房城乡建设、水行政、农业农村、商务、文化和旅游、市场监管、邮政等部门，在生产源头、流通消费、回收处置、垃圾清理等环节建立健全不可降解塑料袋等一次性塑料制品污染全链条治理体系，加强不可降解塑料袋等一次性塑料制品的规范回收和再生利用，提升无害化处置水平"⟩
theorem rule_8ec04bb8721f_20 (e : Evidence) :
    review check_8ec04bb8721f_20 e = .differentLevel ↔
    (e check_8ec04bb8721f_20).area = .yes ∧ ∃ k, (e check_8ec04bb8721f_20).category = some k ∧
      k ∉ check_8ec04bb8721f_20.named := other_level_iff check_8ec04bb8721f_20 e
example : tests check_8ec04bb8721f_20 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第四条（节选）　县级以上人民政府应当把扩大就业放在经济社会发展的突出位置，坚持发展经济与扩大就业并重，实施积极的就业政策；
层级履行核对
-/
def check_c2c340bb3ca0_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "把扩大就业放在经济社会发展的突出位置，坚持发展经济与扩大就业并重，实施积极的就业政策"⟩
theorem rule_c2c340bb3ca0_4 (e : Evidence) :
    review check_c2c340bb3ca0_4 e = .differentLevel ↔
    (e check_c2c340bb3ca0_4).area = .yes ∧ ∃ k, (e check_c2c340bb3ca0_4).category = some k ∧
      k ∉ check_c2c340bb3ca0_4.named := other_level_iff check_c2c340bb3ca0_4 e
example : tests check_c2c340bb3ca0_4 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第三十一条（节选）　县级以上人民政府及有关部门应当鼓励劳动者自主创业，放宽市场准入，凡是法律法规未禁止的行业和领域一律向各类创业主体开放，国家有限制条件和标准的行业和领域要平等对待各类创业主体。
层级履行核对
-/
def check_c2c340bb3ca0_31 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "鼓励劳动者自主创业，放宽市场准入，凡是法律法规未禁止的行业和领域一律向各类创业主体开放，国家有限制条件和标准的行业和领域要平等对待各类创业主体"⟩
theorem rule_c2c340bb3ca0_31 (e : Evidence) :
    review check_c2c340bb3ca0_31 e = .differentLevel ↔
    (e check_c2c340bb3ca0_31).area = .yes ∧ ∃ k, (e check_c2c340bb3ca0_31).category = some k ∧
      k ∉ check_c2c340bb3ca0_31.named := other_level_iff check_c2c340bb3ca0_31 e
example : tests check_c2c340bb3ca0_31 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第四十三条（节选）　县级以上人民政府和有关部门应当有计划地新建、改建、扩建适合残疾人活动的文化、体育、娱乐等公共场所；
层级履行核对
-/
def check_1dfd55235607_43 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "有计划地新建、改建、扩建适合残疾人活动的文化、体育、娱乐等公共场所"⟩
theorem rule_1dfd55235607_43 (e : Evidence) :
    review check_1dfd55235607_43 e = .differentLevel ↔
    (e check_1dfd55235607_43).area = .yes ∧ ∃ k, (e check_1dfd55235607_43).category = some k ∧
      k ∉ check_1dfd55235607_43.named := other_level_iff check_1dfd55235607_43 e
example : tests check_1dfd55235607_43 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第三十一条（节选）　县级以上人民政府水行政主管部门负责对水功能区的纳污能力进行核定，并向同级环境保护主管部门提出该水功能区限制排污总量的意见。
层级职责核对
-/
def check_2a384ddce6c1_31 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .assignment, "对水功能区的纳污能力进行核定，并向同级环境保护主管部门提出该水功能区限制排污总量的意见"⟩
theorem rule_2a384ddce6c1_31 (e : Evidence) :
    review check_2a384ddce6c1_31 e = .differentLevel ↔
    (e check_2a384ddce6c1_31).area = .yes ∧ ∃ k, (e check_2a384ddce6c1_31).category = some k ∧
      k ∉ check_2a384ddce6c1_31.named := other_level_iff check_2a384ddce6c1_31 e
example : tests check_2a384ddce6c1_31 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第五条（节选）　县级以上人民政府负责本行政区域内的文物保护工作，将文物保护事业纳入本级国民经济和社会发展规划，建立健全文物保护工作机制，研究解决本行政区域内文物保护的重大问题。
层级职责核对
-/
def check_51bd77633b37_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的文物保护工作，将文物保护事业纳入本级国民经济和社会发展规划，建立健全文物保护工作机制，研究解决本行政区域内文物保护的重大问题"⟩
theorem rule_51bd77633b37_5 (e : Evidence) :
    review check_51bd77633b37_5 e = .differentLevel ↔
    (e check_51bd77633b37_5).area = .yes ∧ ∃ k, (e check_51bd77633b37_5).category = some k ∧
      k ∉ check_51bd77633b37_5.named := other_level_iff check_51bd77633b37_5 e
example : tests check_51bd77633b37_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第五条（节选）　县级以上人民政府林业草原主管部门负责本行政区域内湿地资源的监督管理，负责湿地保护规划的编制、湿地开发利用的监督管理、湿地生态保护修复等工作。
层级职责核对
-/
def check_78fb7a790ec8_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "林业草原主管部门"), false, .assignment, "本行政区域内湿地资源的监督管理，负责湿地保护规划的编制、湿地开发利用的监督管理、湿地生态保护修复等工作"⟩
theorem rule_78fb7a790ec8_5 (e : Evidence) :
    review check_78fb7a790ec8_5 e = .differentLevel ↔
    (e check_78fb7a790ec8_5).area = .yes ∧ ∃ k, (e check_78fb7a790ec8_5).category = some k ∧
      k ∉ check_78fb7a790ec8_5.named := other_level_iff check_78fb7a790ec8_5 e
example : tests check_78fb7a790ec8_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
