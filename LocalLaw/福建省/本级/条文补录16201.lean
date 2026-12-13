import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第九条（节选）　设区的市、县（市、区）人民政府根据经济社会发展需要，加大对促进科技成果转化基础设施建设的投入。
分句明示机构与承办事项
-/
def check_36b1793e431f_9 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "根据经济社会发展需要，加大对促进科技成果转化基础设施建设的投入", .responsible⟩
theorem rule_36b1793e431f_9 (e : Evidence) :
    review check_36b1793e431f_9 e = finding check_36b1793e431f_9.role true ↔ e.sameCase = true ∧
    e.identity check_36b1793e431f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36b1793e431f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36b1793e431f_9.office check_36b1793e431f_9.remit = .yes :=
  seen_iff check_36b1793e431f_9 e
example : tests check_36b1793e431f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第四条（节选）　城建监察大队经市、县人民政府批准成立，隶属同级建设行政主管部门领导，在业务上接受同级城市规划、市政工程设施、公用事业、市容环境卫生、园林绿化和房地产行政主管部门监督、指导。
分句明示机构与承办事项
-/
def check_f3cf5c86687a_4 : Rule :=
  ⟨"城建监察大队经市、县人民政府", "批准成立，隶属同级建设行政主管部门领导，在业务上接受同级城市规划、市政工程设施、公用事业、市容环境卫生、园林绿化和房地产行政主管部门监督、指导", .responsible⟩
theorem rule_f3cf5c86687a_4 (e : Evidence) :
    review check_f3cf5c86687a_4 e = finding check_f3cf5c86687a_4.role true ↔ e.sameCase = true ∧
    e.identity check_f3cf5c86687a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f3cf5c86687a_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f3cf5c86687a_4.office check_f3cf5c86687a_4.remit = .yes :=
  seen_iff check_f3cf5c86687a_4 e
example : tests check_f3cf5c86687a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第七条（节选）　县级以上地方人民政府宗教事务部门依法对涉及国家利益和社会公共利益的宗教事务进行行政管理，对宗教团体、宗教院校、宗教活动场所进行指导、监督、检查；
分句明示机构与承办事项
-/
def check_ac423f2b220e_7 : Rule :=
  ⟨"县级以上地方人民政府宗教事务部门", "依法对涉及国家利益和社会公共利益的宗教事务进行行政管理，对宗教团体、宗教院校、宗教活动场所进行指导、监督、检查", .responsible⟩
theorem rule_ac423f2b220e_7 (e : Evidence) :
    review check_ac423f2b220e_7 e = finding check_ac423f2b220e_7.role true ↔ e.sameCase = true ∧
    e.identity check_ac423f2b220e_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac423f2b220e_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac423f2b220e_7.office check_ac423f2b220e_7.remit = .yes :=
  seen_iff check_ac423f2b220e_7 e
example : tests check_ac423f2b220e_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第四条（节选）　发展改革、财政、教育、民政、公安、卫生健康、司法行政、文化和旅游、市场监督管理、人力资源和社会保障、应急管理、网信、体育、广播电视、新闻出版等部门和人民检察院、人民法院按照各自职责做好未成年人保护相关工作。
分句明示机构与承办事项
-/
def check_db4030f7699c_4 : Rule :=
  ⟨"发展改革、财政、教育、民政、公安、卫生健康、司法行政、文化和旅游、市场监督管理、人力资源和社会保障、应急管理、网信、体育、广播电视、新闻出版等部门和人民检察院、人民法院", "按照各自职责做好未成年人保护相关工作", .responsible⟩
theorem rule_db4030f7699c_4 (e : Evidence) :
    review check_db4030f7699c_4 e = finding check_db4030f7699c_4.role true ↔ e.sameCase = true ∧
    e.identity check_db4030f7699c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db4030f7699c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db4030f7699c_4.office check_db4030f7699c_4.remit = .yes :=
  seen_iff check_db4030f7699c_4 e
example : tests check_db4030f7699c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第五条（节选）　省人民政府及沿海设区的市人民政府发展和改革行政主管部门会同海洋与渔业等行政主管部门编制海岸带保护与利用规划。
分句明示机构与承办事项
-/
def check_f2574a4b8563_5 : Rule :=
  ⟨"省人民政府及沿海设区的市人民政府发展和改革行政主管部门", "会同海洋与渔业等行政主管部门编制海岸带保护与利用规划", .responsible⟩
theorem rule_f2574a4b8563_5 (e : Evidence) :
    review check_f2574a4b8563_5 e = finding check_f2574a4b8563_5.role true ↔ e.sameCase = true ∧
    e.identity check_f2574a4b8563_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f2574a4b8563_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f2574a4b8563_5.office check_f2574a4b8563_5.remit = .yes :=
  seen_iff check_f2574a4b8563_5 e
example : tests check_f2574a4b8563_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第二十四条（节选）　交通运输、文化和旅游、生态环境、体育、海洋渔业、海事等部门或者机构按照职责开展乡镇船舶业务和技术指导工作，依法查处乡镇船舶违法违规行为。
分句明示机构与承办事项
-/
def check_2a297d8fe7c6_24 : Rule :=
  ⟨"交通运输、文化和旅游、生态环境、体育、海洋渔业、海事等部门或者机构", "按照职责开展乡镇船舶业务和技术指导工作，依法查处乡镇船舶违法违规行为", .responsible⟩
theorem rule_2a297d8fe7c6_24 (e : Evidence) :
    review check_2a297d8fe7c6_24 e = finding check_2a297d8fe7c6_24.role true ↔ e.sameCase = true ∧
    e.identity check_2a297d8fe7c6_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a297d8fe7c6_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a297d8fe7c6_24.office check_2a297d8fe7c6_24.remit = .yes :=
  seen_iff check_2a297d8fe7c6_24 e
example : tests check_2a297d8fe7c6_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第四十八条（节选）　消防救援机构统一组织和指挥火灾现场扑救。
分句明示机构与承办事项
-/
def check_ef8e53219b83_48 : Rule :=
  ⟨"消防救援机构", "统一组织和指挥火灾现场扑救", .responsible⟩
theorem rule_ef8e53219b83_48 (e : Evidence) :
    review check_ef8e53219b83_48 e = finding check_ef8e53219b83_48.role true ↔ e.sameCase = true ∧
    e.identity check_ef8e53219b83_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef8e53219b83_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef8e53219b83_48.office check_ef8e53219b83_48.remit = .yes :=
  seen_iff check_ef8e53219b83_48 e
example : tests check_ef8e53219b83_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第五十六条（节选）　专项维修资金以物业服务区域或者建设项目为单位设立账户，按照房屋户门号设立分户账。
分句明示机构与承办事项
-/
def check_52156570acf2_56 : Rule :=
  ⟨"专项维修资金以物业服务区域或者建设项目为单位", "设立账户，按照房屋户门号设立分户账", .responsible⟩
theorem rule_52156570acf2_56 (e : Evidence) :
    review check_52156570acf2_56 e = finding check_52156570acf2_56.role true ↔ e.sameCase = true ∧
    e.identity check_52156570acf2_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52156570acf2_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52156570acf2_56.office check_52156570acf2_56.remit = .yes :=
  seen_iff check_52156570acf2_56 e
example : tests check_52156570acf2_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第六条（节选）　省人民政府生态环境、自然资源、水行政、海洋与渔业、应急管理、住房和城乡建设、农业农村、林业、工业和信息化、市场监督管理以及其他有关部门按照各自职责，制定、完善闽江、九龙江流域水环境质量和污染物排放、水资源节约集约利用、生态流量、生物多样性保护、水产养殖、防灾减灾等标准，建立健全流域生态标准体系。
分句明示机构与承办事项
-/
def check_c69bb6a47609_6 : Rule :=
  ⟨"省人民政府生态环境、自然资源、水行政、海洋与渔业、应急管理、住房和城乡建设、农业农村、林业、工业和信息化、市场监督管理以及其他有关部门", "按照各自职责，制定、完善闽江、九龙江流域水环境质量和污染物排放、水资源节约集约利用、生态流量、生物多样性保护、水产养殖、防灾减灾等标准，建立健全流域生态标准体系", .responsible⟩
theorem rule_c69bb6a47609_6 (e : Evidence) :
    review check_c69bb6a47609_6 e = finding check_c69bb6a47609_6.role true ↔ e.sameCase = true ∧
    e.identity check_c69bb6a47609_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c69bb6a47609_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c69bb6a47609_6.office check_c69bb6a47609_6.remit = .yes :=
  seen_iff check_c69bb6a47609_6 e
example : tests check_c69bb6a47609_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第三十六条（节选）　福州市、漳州市等设区的市人民政府会同省人民政府有关部门按照陆海统筹、河海联动的要求，制定实施闽江、九龙江河口生态修复和其他保护措施方案，保障水安全，采取有效措施防止河床下切和海水入侵。
分句明示机构与承办事项
-/
def check_c69bb6a47609_36 : Rule :=
  ⟨"福州市、漳州市等设区的市人民政府", "会同省人民政府有关部门按照陆海统筹、河海联动的要求，制定实施闽江、九龙江河口生态修复和其他保护措施方案，保障水安全，采取有效措施防止河床下切和海水入侵", .responsible⟩
theorem rule_c69bb6a47609_36 (e : Evidence) :
    review check_c69bb6a47609_36 e = finding check_c69bb6a47609_36.role true ↔ e.sameCase = true ∧
    e.identity check_c69bb6a47609_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c69bb6a47609_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c69bb6a47609_36.office check_c69bb6a47609_36.remit = .yes :=
  seen_iff check_c69bb6a47609_36 e
example : tests check_c69bb6a47609_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第四条（节选）　县级以上地方人民政府对本行政区域的食品安全监督管理工作负责，统一领导、组织、协调本行政区域的食品安全监督管理工作以及食品安全突发事件应对工作，建立健全食品安全监督管理和信息共享机制，加强食品安全风险监测和队伍建设，并将食品安全监督管理所需经费列入本级政府财政预算。
分句明示机构与承办事项
-/
def check_13c31f72871c_4 : Rule :=
  ⟨"县级以上地方人民政府", "对本行政区域的食品安全监督管理工作负责，统一领导、组织、协调本行政区域的食品安全监督管理工作以及食品安全突发事件应对工作，建立健全食品安全监督管理和信息共享机制，加强食品安全风险监测和队伍建设，并将食品安全监督管理所需经费列入本级政府财政预算", .responsible⟩
theorem rule_13c31f72871c_4 (e : Evidence) :
    review check_13c31f72871c_4 e = finding check_13c31f72871c_4.role true ↔ e.sameCase = true ∧
    e.identity check_13c31f72871c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_13c31f72871c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_13c31f72871c_4.office check_13c31f72871c_4.remit = .yes :=
  seen_iff check_13c31f72871c_4 e
example : tests check_13c31f72871c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第十二条（节选）　省人民政府卫生行政部门负责组织本省食品安全风险评估工作，成立由医学、农业、食品、营养、生物、环境等方面专家组成的食品安全风险评估专家委员会进行食品安全风险评估。
分句明示机构与承办事项
-/
def check_13c31f72871c_12 : Rule :=
  ⟨"省人民政府卫生行政部门", "负责组织本省食品安全风险评估工作，成立由医学、农业、食品、营养、生物、环境等方面专家组成的食品安全风险评估专家委员会进行食品安全风险评估", .responsible⟩
theorem rule_13c31f72871c_12 (e : Evidence) :
    review check_13c31f72871c_12 e = finding check_13c31f72871c_12.role true ↔ e.sameCase = true ∧
    e.identity check_13c31f72871c_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_13c31f72871c_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_13c31f72871c_12.office check_13c31f72871c_12.remit = .yes :=
  seen_iff check_13c31f72871c_12 e
example : tests check_13c31f72871c_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
