import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第二十五条（节选）　县级以上人民政府信息化行政主管部门会同有关部门组织编制本行政区域信息技术推广应用指南，
会同机构与办理环节
-/
def check_ad01ba2e01b0_25 : Rule :=
  ⟨"县级以上人民政府信息化行政主管部门", "有关部门", "组织编制本行政区域信息技术推广应用指南", false⟩
theorem rule_ad01ba2e01b0_25 (e : Evidence) :
    review check_ad01ba2e01b0_25 e = .matched ↔ confirmed check_ad01ba2e01b0_25 e :=
  matched_iff check_ad01ba2e01b0_25 e
example : tests check_ad01ba2e01b0_25 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第十六条（节选）　县级以上地方各级人民代表大会代表名额中分配给当地驻军的名额，由各该级人民代表大会常务委员会会同当地驻军领导机关协商确定。
会同机构与办理环节
-/
def check_e5d95655f0a8_16 : Rule :=
  ⟨"县级以上地方各级人民代表大会代表名额中分配给当地驻军的名额，由各该级人民代表大会常务委员会", "当地驻军领导机关", "协商确定", false⟩
theorem rule_e5d95655f0a8_16 (e : Evidence) :
    review check_e5d95655f0a8_16 e = .matched ↔ confirmed check_e5d95655f0a8_16 e :=
  matched_iff check_e5d95655f0a8_16 e
example : tests check_e5d95655f0a8_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第十九条（节选）　基本农田的开发、复垦、整治，由县级以上人民政府国土资源行政部门会同同级财政部门、农业行政部门共同编制用款计划，
会同机构与办理环节
-/
def check_a5f4787c5811_19 : Rule :=
  ⟨"基本农田的开发、复垦、整治，由县级以上人民政府国土资源行政部门", "同级财政部门、农业行政部门", "共同编制用款计划", false⟩
theorem rule_a5f4787c5811_19 (e : Evidence) :
    review check_a5f4787c5811_19 e = .matched ↔ confirmed check_a5f4787c5811_19 e :=
  matched_iff check_a5f4787c5811_19 e
example : tests check_a5f4787c5811_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第二十八条（节选）　因生产、建设等造成污染基本农田的，由县级以上环境保护管理部门会同国土资源行政部门责令限期治理，
会同机构与办理环节
-/
def check_a5f4787c5811_28 : Rule :=
  ⟨"因生产、建设等造成污染基本农田的，由县级以上环境保护管理部门", "国土资源行政部门", "责令限期治理", false⟩
theorem rule_a5f4787c5811_28 (e : Evidence) :
    review check_a5f4787c5811_28 e = .matched ↔ confirmed check_a5f4787c5811_28 e :=
  matched_iff check_a5f4787c5811_28 e
example : tests check_a5f4787c5811_28 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第十八条（节选）　省人民政府水行政主管部门会同同级有关部门编制省和跨市、州的水中长期供求规划，
会同机构与办理环节
-/
def check_76fa98a93921_18 : Rule :=
  ⟨"省人民政府水行政主管部门", "同级有关部门", "编制省和跨市、州的水中长期供求规划", false⟩
theorem rule_76fa98a93921_18 (e : Evidence) :
    review check_76fa98a93921_18 e = .matched ↔ confirmed check_76fa98a93921_18 e :=
  matched_iff check_76fa98a93921_18 e
example : tests check_76fa98a93921_18 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第三十一条（节选）　反映地方文化习俗、民族风貌、历史人物、特色品牌等的档案，其具体范围由省档案主管部门会同同级有关部门确定。
会同机构与办理环节
-/
def check_97a7792f7b11_31 : Rule :=
  ⟨"反映地方文化习俗、民族风貌、历史人物、特色品牌等的档案，其具体范围由省档案主管部门", "同级有关部门", "确定", false⟩
theorem rule_97a7792f7b11_31 (e : Evidence) :
    review check_97a7792f7b11_31 e = .matched ↔ confirmed check_97a7792f7b11_31 e :=
  matched_iff check_97a7792f7b11_31 e
example : tests check_97a7792f7b11_31 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第七条（节选）　跨行政区域流域的水资源保护规划，由共同的上一级人民政府水行政主管部门会同有关部门编制，
会同机构与办理环节
-/
def check_1f2bc661ef49_7 : Rule :=
  ⟨"跨行政区域流域的水资源保护规划，由共同的上一级人民政府水行政主管部门", "有关部门", "编制", false⟩
theorem rule_1f2bc661ef49_7 (e : Evidence) :
    review check_1f2bc661ef49_7 e = .matched ↔ confirmed check_1f2bc661ef49_7 e :=
  matched_iff check_1f2bc661ef49_7 e
example : tests check_1f2bc661ef49_7 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第十一条（节选）　一般湿地的名录及范围，由市州、县级人民政府林业行政主管部门会同有关部门提出，
会同机构与办理环节
-/
def check_e9596a42e5c3_11 : Rule :=
  ⟨"一般湿地的名录及范围，由市州、县级人民政府林业行政主管部门", "有关部门", "提出", false⟩
theorem rule_e9596a42e5c3_11 (e : Evidence) :
    review check_e9596a42e5c3_11 e = .matched ↔ confirmed check_e9596a42e5c3_11 e :=
  matched_iff check_e9596a42e5c3_11 e
example : tests check_e9596a42e5c3_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第二十二条（节选）　县级以上人民政府自然资源主管部门会同有关部门组织开展本行政区域内的基础性地质调查；
会同机构与办理环节
-/
def check_7d8b127ab40a_22 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "有关部门", "组织开展本行政区域内的基础性地质调查", false⟩
theorem rule_7d8b127ab40a_22 (e : Evidence) :
    review check_7d8b127ab40a_22 e = .matched ↔ confirmed check_7d8b127ab40a_22 e :=
  matched_iff check_7d8b127ab40a_22 e
example : tests check_7d8b127ab40a_22 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第四条（节选）　两湖饮用水水源保护区和饮用水水源准保护区由省人民政府生态环境主管部门会同有关部门提出划定方案，
会同机构与办理环节
-/
def check_cc8208665eda_4 : Rule :=
  ⟨"两湖饮用水水源保护区和饮用水水源准保护区由省人民政府生态环境主管部门", "有关部门", "提出划定方案", false⟩
theorem rule_cc8208665eda_4 (e : Evidence) :
    review check_cc8208665eda_4 e = .matched ↔ confirmed check_cc8208665eda_4 e :=
  matched_iff check_cc8208665eda_4 e
example : tests check_cc8208665eda_4 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第五条（节选）　两湖流域水资源环境总体规划，由省人民政府生态环境主管部门会同贵阳市、安顺市、黔南布依族苗族自治州人民政府和有关部门拟定，
会同机构与办理环节
-/
def check_cc8208665eda_5 : Rule :=
  ⟨"两湖流域水资源环境总体规划，由省人民政府生态环境主管部门", "贵阳市、安顺市、黔南布依族苗族自治州人民政府和有关部门", "拟定", false⟩
theorem rule_cc8208665eda_5 (e : Evidence) :
    review check_cc8208665eda_5 e = .matched ↔ confirmed check_cc8208665eda_5 e :=
  matched_iff check_cc8208665eda_5 e
example : tests check_cc8208665eda_5 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第三十四条（节选）　省人民政府节能主管部门会同省统计部门定期公布重点用能单位名单。
会同机构与办理环节
-/
def check_ff441e9bcb99_34 : Rule :=
  ⟨"省人民政府节能主管部门", "省统计部门", "定期公布重点用能单位名单", false⟩
theorem rule_ff441e9bcb99_34 (e : Evidence) :
    review check_ff441e9bcb99_34 e = .matched ↔ confirmed check_ff441e9bcb99_34 e :=
  matched_iff check_ff441e9bcb99_34 e
example : tests check_ff441e9bcb99_34 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第三十八条（节选）　省、市州人民政府节能主管部门会同同级有关部门对重点用能单位报送的能源利用状况报告进行审查。
会同机构与办理环节
-/
def check_ff441e9bcb99_38 : Rule :=
  ⟨"省、市州人民政府节能主管部门", "同级有关部门", "对重点用能单位报送的能源利用状况报告进行审查", false⟩
theorem rule_ff441e9bcb99_38 (e : Evidence) :
    review check_ff441e9bcb99_38 e = .matched ↔ confirmed check_ff441e9bcb99_38 e :=
  matched_iff check_ff441e9bcb99_38 e
example : tests check_ff441e9bcb99_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第四十一条（节选）　省人民政府节能主管部门会同省工业和信息化等有关部门推进节能技术研究、开发和应用，
会同机构与办理环节
-/
def check_ff441e9bcb99_41 : Rule :=
  ⟨"省人民政府节能主管部门", "省工业和信息化等有关部门", "推进节能技术研究、开发和应用", false⟩
theorem rule_ff441e9bcb99_41 (e : Evidence) :
    review check_ff441e9bcb99_41 e = .matched ↔ confirmed check_ff441e9bcb99_41 e :=
  matched_iff check_ff441e9bcb99_41 e
example : tests check_ff441e9bcb99_41 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第四十二条（节选）　省人民政府节能主管部门会同省工业和信息化等有关部门制定并公布节能技术、节能产品的推广目录，
会同机构与办理环节
-/
def check_ff441e9bcb99_42 : Rule :=
  ⟨"省人民政府节能主管部门", "省工业和信息化等有关部门", "制定并公布节能技术、节能产品的推广目录", false⟩
theorem rule_ff441e9bcb99_42 (e : Evidence) :
    review check_ff441e9bcb99_42 e = .matched ↔ confirmed check_ff441e9bcb99_42 e :=
  matched_iff check_ff441e9bcb99_42 e
example : tests check_ff441e9bcb99_42 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第十二条（节选）　省人民政府农业农村行政主管部门会同标准化行政主管部门制定茶树标准化种植技术规程。
会同机构与办理环节
-/
def check_4d625032bfb3_12 : Rule :=
  ⟨"省人民政府农业农村行政主管部门", "标准化行政主管部门", "制定茶树标准化种植技术规程", false⟩
theorem rule_4d625032bfb3_12 (e : Evidence) :
    review check_4d625032bfb3_12 e = .matched ↔ confirmed check_4d625032bfb3_12 e :=
  matched_iff check_4d625032bfb3_12 e
example : tests check_4d625032bfb3_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第三十一条（节选）　机动车驾驶员培训合同示范文本由省人民政府工商行政管理部门会同同级交通运输行政主管部门制定。
会同机构与办理环节
-/
def check_af7c70afe5e8_31 : Rule :=
  ⟨"机动车驾驶员培训合同示范文本由省人民政府工商行政管理部门", "同级交通运输行政主管部门", "制定", false⟩
theorem rule_af7c70afe5e8_31 (e : Evidence) :
    review check_af7c70afe5e8_31 e = .matched ↔ confirmed check_af7c70afe5e8_31 e :=
  matched_iff check_af7c70afe5e8_31 e
example : tests check_af7c70afe5e8_31 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第五十九条（节选）　道路运输管理机构收取道路运输牌证、票据工本费标准，由省价格行政主管部门、财政部门会同省交通运输行政主管部门核定。
会同机构与办理环节
-/
def check_af7c70afe5e8_59 : Rule :=
  ⟨"道路运输管理机构收取道路运输牌证、票据工本费标准，由省价格行政主管部门、财政部门", "省交通运输行政主管部门", "核定", false⟩
theorem rule_af7c70afe5e8_59 (e : Evidence) :
    review check_af7c70afe5e8_59 e = .matched ↔ confirmed check_af7c70afe5e8_59 e :=
  matched_iff check_af7c70afe5e8_59 e
example : tests check_af7c70afe5e8_59 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
