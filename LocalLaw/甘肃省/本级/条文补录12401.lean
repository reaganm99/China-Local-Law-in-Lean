import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第六十四条（节选）　省人民代表大会选举的省人民代表大会常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会成员，选举的本省出席全国人民代表大会代表名单，由主席团发布省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_12b985e4e692_64 : Rule :=
  ⟨"省人民代表大会选举的省人民代表大会常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会成员，选举的本省出席全国人民代表大会代表名单，", "主席团", .listed, "发布省人民代表大会公告予以公布"⟩
theorem rule_12b985e4e692_64 (e : Evidence) :
    recorded check_12b985e4e692_64 e = true ↔ e.inScope check_12b985e4e692_64.context = true ∧
      e.sameMatter = true ∧ required check_12b985e4e692_64 e :=
  recorded_iff check_12b985e4e692_64 e
example : tests check_12b985e4e692_64 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第三十七条（节选）　违反本条例规定，用人单位扣减见义勇为人员的工资、奖金以及其他福利待遇的，由人社部门进行批评教育，并责令改正。
明列经办方与办理记录
-/
def check_17d1838a5481_37 : Rule :=
  ⟨"违反本条例规定，用人单位扣减见义勇为人员的工资、奖金以及其他福利待遇的，", "人社部门", .listed, "进行批评教育，并责令改正"⟩
theorem rule_17d1838a5481_37 (e : Evidence) :
    recorded check_17d1838a5481_37 e = true ↔ e.inScope check_17d1838a5481_37.context = true ∧
      e.sameMatter = true ∧ required check_17d1838a5481_37 e :=
  recorded_iff check_17d1838a5481_37 e
example : tests check_17d1838a5481_37 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第三十八条（节选）　违反本条例规定，用人单位对致残的见义勇为人员的工作不进行适当调整的，由人社部门进行批评教育，并责令改正。
明列经办方与办理记录
-/
def check_17d1838a5481_38 : Rule :=
  ⟨"违反本条例规定，用人单位对致残的见义勇为人员的工作不进行适当调整的，", "人社部门", .listed, "进行批评教育，并责令改正"⟩
theorem rule_17d1838a5481_38 (e : Evidence) :
    recorded check_17d1838a5481_38 e = true ↔ e.inScope check_17d1838a5481_38.context = true ∧
      e.sameMatter = true ∧ required check_17d1838a5481_38 e :=
  recorded_iff check_17d1838a5481_38 e
example : tests check_17d1838a5481_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第四十条（节选）　对招用应受义务教育的儿童、少年做工、经商或者从事其他劳动的单位或个人，由县（市、区）人民政府工商行政管理部门给予批评教育，责令停止招用。
明列经办方与办理记录
-/
def check_8ea3a0226edc_40 : Rule :=
  ⟨"对招用应受义务教育的儿童、少年做工、经商或者从事其他劳动的单位或个人，", "县（市、区）人民政府工商行政管理部门", .listed, "给予批评教育，责令停止招用"⟩
theorem rule_8ea3a0226edc_40 (e : Evidence) :
    recorded check_8ea3a0226edc_40 e = true ↔ e.inScope check_8ea3a0226edc_40.context = true ∧
      e.sameMatter = true ∧ required check_8ea3a0226edc_40 e :=
  recorded_iff check_8ea3a0226edc_40 e
example : tests check_8ea3a0226edc_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第十条（节选）　选举委员会下设选举办公室等工作机构，其人选分别由县、乡两级选举委员会决定，主要职责是办理选举工作的具体事务，督促、指导、检查、落实选举各个阶段、各个环节的工作部署和工作任务。
明列经办方与办理记录
-/
def check_c41837ddbaee_10 : Rule :=
  ⟨"选举委员会下设选举办公室等工作机构，其人选分别", "县、乡两级选举委员会", .listed, "决定，主要职责是办理选举工作的具体事务，督促、指导、检查、落实选举各个阶段、各个环节的工作部署和工作任务"⟩
theorem rule_c41837ddbaee_10 (e : Evidence) :
    recorded check_c41837ddbaee_10 e = true ↔ e.inScope check_c41837ddbaee_10.context = true ∧
      e.sameMatter = true ∧ required check_c41837ddbaee_10 e :=
  recorded_iff check_c41837ddbaee_10 e
example : tests check_c41837ddbaee_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第二十八条（节选）　卫生行政部门核发的母婴保健技术服务执业许可证、母婴保健技术考核合格证、家庭接生员技术合格证有效期3年，期满后由原发证机关重新审核。
明列经办方与办理记录
-/
def check_27584b7c4922_28 : Rule :=
  ⟨"卫生行政部门核发的母婴保健技术服务执业许可证、母婴保健技术考核合格证、家庭接生员技术合格证有效期3年，期满后", "原发证机关", .listed, "重新审核"⟩
theorem rule_27584b7c4922_28 (e : Evidence) :
    recorded check_27584b7c4922_28 e = true ↔ e.inScope check_27584b7c4922_28.context = true ∧
      e.sameMatter = true ∧ required check_27584b7c4922_28 e :=
  recorded_iff check_27584b7c4922_28 e
example : tests check_27584b7c4922_28 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第三十八条（节选）　商品房在销售合同质量保证期限内出现工程质量缺陷，由建设单位承担保修责任和维修费用，建设单位可以依法向有关责任单位追偿。
明列经办方与办理记录
-/
def check_40eb5e28222a_38 : Rule :=
  ⟨"商品房在销售合同质量保证期限内出现工程质量缺陷，", "建设单位", .listed, "承担保修责任和维修费用，建设单位可以依法向有关责任单位追偿"⟩
theorem rule_40eb5e28222a_38 (e : Evidence) :
    recorded check_40eb5e28222a_38 e = true ↔ e.inScope check_40eb5e28222a_38.context = true ∧
      e.sameMatter = true ∧ required check_40eb5e28222a_38 e :=
  recorded_iff check_40eb5e28222a_38 e
example : tests check_40eb5e28222a_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第七条（节选）　执行委员会是理事会的常设执行机构，其人员组成由理事会决定，向理事会负责并报告工作。
明列经办方与办理记录
-/
def check_1fd4b000f950_7 : Rule :=
  ⟨"执行委员会是理事会的常设执行机构，其人员组成", "理事会", .listed, "决定，向理事会负责并报告工作"⟩
theorem rule_1fd4b000f950_7 (e : Evidence) :
    recorded check_1fd4b000f950_7 e = true ↔ e.inScope check_1fd4b000f950_7.context = true ∧
      e.sameMatter = true ∧ required check_1fd4b000f950_7 e :=
  recorded_iff check_1fd4b000f950_7 e
example : tests check_1fd4b000f950_7 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第三十条（节选）　职工代表大会闭会期间，企业、事业单位、社会组织工会可以组织召开职工代表团（组）长和专门委员会（小组）负责人联席会议，根据职工代表大会的授权，研究解决临时出现的重要问题和职工代表大会决议、决定在执行中出现的问题，并向下一次职工代表大会报告，由大会予以确认。
明列经办方与办理记录
-/
def check_90463e8bf2b2_30 : Rule :=
  ⟨"职工代表大会闭会期间，企业、事业单位、社会组织工会可以组织召开职工代表团（组）长和专门委员会（小组）负责人联席会议，根据职工代表大会的授权，研究解决临时出现的重要问题和职工代表大会决议、决定在执行中出现的问题，并向下一次职工代表大会报告，", "大会", .listed, "予以确认"⟩
theorem rule_90463e8bf2b2_30 (e : Evidence) :
    recorded check_90463e8bf2b2_30 e = true ↔ e.inScope check_90463e8bf2b2_30.context = true ∧
      e.sameMatter = true ∧ required check_90463e8bf2b2_30 e :=
  recorded_iff check_90463e8bf2b2_30 e
example : tests check_90463e8bf2b2_30 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第二十二条（节选）　自然保护区管理所需经费，由申请建立自然保护区的人民政府安排，自然保护区行政主管部门可给予适当的资金补助。
明列经办方与办理记录
-/
def check_a20a495ffee9_22 : Rule :=
  ⟨"自然保护区管理所需经费，", "申请建立自然保护区的人民政府", .listed, "安排，自然保护区行政主管部门可给予适当的资金补助"⟩
theorem rule_a20a495ffee9_22 (e : Evidence) :
    recorded check_a20a495ffee9_22 e = true ↔ e.inScope check_a20a495ffee9_22.context = true ∧
      e.sameMatter = true ∧ required check_a20a495ffee9_22 e :=
  recorded_iff check_a20a495ffee9_22 e
example : tests check_a20a495ffee9_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第四十七条（节选）　集中生产、交易市场开办者、柜台出租者和展销会、庙会、博览会等举办者违反本条例第十六条第一款规定的，由县级以上人民政府市场监督管理部门按照《中华人民共和国食品安全法》第一百三十条规定查处。
明列经办方与办理记录
-/
def check_7331dedaea1a_47 : Rule :=
  ⟨"集中生产、交易市场开办者、柜台出租者和展销会、庙会、博览会等举办者违反本条例第十六条第一款规定的，", "县级以上人民政府市场监督管理部门", .listed, "按照《中华人民共和国食品安全法》第一百三十条规定查处"⟩
theorem rule_7331dedaea1a_47 (e : Evidence) :
    recorded check_7331dedaea1a_47 e = true ↔ e.inScope check_7331dedaea1a_47.context = true ∧
      e.sameMatter = true ∧ required check_7331dedaea1a_47 e :=
  recorded_iff check_7331dedaea1a_47 e
example : tests check_7331dedaea1a_47 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
