import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第三十九条（节选）　县（市、区）人民政府应当推进农村清洁能源高效利用，鼓励使用电能、太阳能、风能、燃气、沼气等清洁能源。
并列两项任务
-/
def check_2d4b794c1475_39 : Rule := ⟨"县（市、区）人民政府", "推进农村清洁能源高效利用", "鼓励使用电能、太阳能、风能、燃气、沼气等清洁能源", []⟩
theorem rule_2d4b794c1475_39 (x : Record) :
    review check_2d4b794c1475_39 x = .missing ↔ gap check_2d4b794c1475_39 x :=
  missing_iff check_2d4b794c1475_39 x
example : tests check_2d4b794c1475_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第二十八条（节选）　市、县（区）人民政府城镇绿化行政主管部门应当加强绿化资源调查、监测和监控，编制绿化防灾应急预案，健全灾害预警预防控制体系，建立绿化管理信息系统。
并列四项任务
-/
def check_841d63c6c2e1_28 : Rule := ⟨"市、县（区）人民政府城镇绿化行政主管部门", "加强绿化资源调查、监测和监控", "编制绿化防灾应急预案", ["健全灾害预警预防控制体系", "建立绿化管理信息系统"]⟩
theorem rule_841d63c6c2e1_28 (x : Record) :
    review check_841d63c6c2e1_28 x = .missing ↔ gap check_841d63c6c2e1_28 x :=
  missing_iff check_841d63c6c2e1_28 x
example : tests check_841d63c6c2e1_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当加强农村环境整治和保护，完善垃圾和污水处理等设施，改善农村人居环境；
并列三项任务
-/
def check_ebc49b155cab_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强农村环境整治和保护", "完善垃圾和污水处理等设施", ["改善农村人居环境"]⟩
theorem rule_ebc49b155cab_29 (x : Record) :
    review check_ebc49b155cab_29 x = .missing ↔ gap check_ebc49b155cab_29 x :=
  missing_iff check_ebc49b155cab_29 x
example : tests check_ebc49b155cab_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第十条（节选）　市、县（市、区）人民政府水行政、林草等有关部门应当采取绿化造林、湿地修复、水生物净化等措施涵养水源、保持水土，促进泉域生态自然修复。
并列两项任务
-/
def check_aa6ea792ce09_10 : Rule := ⟨"市、县（市、区）人民政府水行政、林草等有关部门", "采取绿化造林、湿地修复、水生物净化等措施涵养水源、保持水土", "促进泉域生态自然修复", []⟩
theorem rule_aa6ea792ce09_10 (x : Record) :
    review check_aa6ea792ce09_10 x = .missing ↔ gap check_aa6ea792ce09_10 x :=
  missing_iff check_aa6ea792ce09_10 x
example : tests check_aa6ea792ce09_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门应当落实节水要求，培育节水产业、建设节水设施，推广节水新技术与新工艺，加强对泉域取水行为、用水过程的管理和监督。
并列四项任务
-/
def check_aa6ea792ce09_11 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "落实节水要求", "培育节水产业、建设节水设施", ["推广节水新技术与新工艺", "加强对泉域取水行为、用水过程的管理和监督"]⟩
theorem rule_aa6ea792ce09_11 (x : Record) :
    review check_aa6ea792ce09_11 x = .missing ↔ gap check_aa6ea792ce09_11 x :=
  missing_iff check_aa6ea792ce09_11 x
example : tests check_aa6ea792ce09_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第十二条（节选）　市、县（市、区）人民政府应当开展对泉域水资源生态、历史文化、科研价值的发掘、整理、研究和利用工作，保护泉域水资源文化和自然遗产。
并列两项任务
-/
def check_aa6ea792ce09_12 : Rule := ⟨"市、县（市、区）人民政府", "开展对泉域水资源生态、历史文化、科研价值的发掘、整理、研究和利用工作", "保护泉域水资源文化和自然遗产", []⟩
theorem rule_aa6ea792ce09_12 (x : Record) :
    review check_aa6ea792ce09_12 x = .missing ↔ gap check_aa6ea792ce09_12 x :=
  missing_iff check_aa6ea792ce09_12 x
example : tests check_aa6ea792ce09_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第十五条（节选）　县（市、区）人民政府有关部门应当加强对泉域水资源的监督检查，建立监督举报、信息通报和联合执法等协作机制，依法查处污染、破坏泉域水资源的违法行为。
并列三项任务
-/
def check_aa6ea792ce09_15 : Rule := ⟨"县（市、区）人民政府有关部门", "加强对泉域水资源的监督检查", "建立监督举报、信息通报和联合执法等协作机制", ["依法查处污染、破坏泉域水资源的违法行为"]⟩
theorem rule_aa6ea792ce09_15 (x : Record) :
    review check_aa6ea792ce09_15 x = .missing ↔ gap check_aa6ea792ce09_15 x :=
  missing_iff check_aa6ea792ce09_15 x
example : tests check_aa6ea792ce09_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当加强饮用水水源地保护和节约用水的宣传教育，提高公众参与饮用水水源地保护的意识和能力。
并列两项任务
-/
def check_db6e3f0fe175_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强饮用水水源地保护和节约用水的宣传教育", "提高公众参与饮用水水源地保护的意识和能力", []⟩
theorem rule_db6e3f0fe175_7 (x : Record) :
    review check_db6e3f0fe175_7 x = .missing ↔ gap check_db6e3f0fe175_7 x :=
  missing_iff check_db6e3f0fe175_7 x
example : tests check_db6e3f0fe175_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第十条（节选）　市、县（市、区）人民政府应当公布本行政区域内集中式饮用水水源地、备用集中式饮用水水源地的名称以及保护区范围，实行名录管理。
并列两项任务
-/
def check_db6e3f0fe175_10 : Rule := ⟨"市、县（市、区）人民政府", "公布本行政区域内集中式饮用水水源地、备用集中式饮用水水源地的名称以及保护区范围", "实行名录管理", []⟩
theorem rule_db6e3f0fe175_10 (x : Record) :
    review check_db6e3f0fe175_10 x = .missing ↔ gap check_db6e3f0fe175_10 x :=
  missing_iff check_db6e3f0fe175_10 x
example : tests check_db6e3f0fe175_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第二十四条（节选）　市、县（市、区）人民政府水行政、林业草原等有关部门应当加强保护区以及有关流域水土保持、水源涵养林、湿地和草地的保护和建设，提高水源地生态系统的自净能力，保障饮用水水源安全。
并列三项任务
-/
def check_db6e3f0fe175_24 : Rule := ⟨"市、县（市、区）人民政府水行政、林业草原等有关部门", "加强保护区以及有关流域水土保持、水源涵养林、湿地和草地的保护和建设", "提高水源地生态系统的自净能力", ["保障饮用水水源安全"]⟩
theorem rule_db6e3f0fe175_24 (x : Record) :
    review check_db6e3f0fe175_24 x = .missing ↔ gap check_db6e3f0fe175_24 x :=
  missing_iff check_db6e3f0fe175_24 x
example : tests check_db6e3f0fe175_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立健全集中式饮用水水源地保护联防联控和执法协作机制，统筹协调集中式饮用水水源地的联合执法工作。
并列两项任务
-/
def check_db6e3f0fe175_27 : Rule := ⟨"市、县（市、区）人民政府", "建立健全集中式饮用水水源地保护联防联控和执法协作机制", "统筹协调集中式饮用水水源地的联合执法工作", []⟩
theorem rule_db6e3f0fe175_27 (x : Record) :
    review check_db6e3f0fe175_27 x = .missing ↔ gap check_db6e3f0fe175_27 x :=
  missing_iff check_db6e3f0fe175_27 x
example : tests check_db6e3f0fe175_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第三十六条（节选）　市、县（市、区）人民政府文化和旅游、退役军人事务行政部门应当加大革命遗址的宣传推介，运用陈列展览、影像宣传、融媒体传播、历史情境再现等方式，宣传和展示革命遗址和革命文化。
并列三项任务
-/
def check_5db6512e4cd0_36 : Rule := ⟨"市、县（市、区）人民政府文化和旅游、退役军人事务行政部门", "加大革命遗址的宣传推介", "运用陈列展览、影像宣传、融媒体传播、历史情境再现等方式", ["宣传和展示革命遗址和革命文化"]⟩
theorem rule_5db6512e4cd0_36 (x : Record) :
    review check_5db6512e4cd0_36 x = .missing ↔ gap check_5db6512e4cd0_36 x :=
  missing_iff check_5db6512e4cd0_36 x
example : tests check_5db6512e4cd0_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
