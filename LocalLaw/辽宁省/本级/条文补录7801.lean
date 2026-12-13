import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第五十条（节选）　常务委员会决定接受辞职后，报省人民代表大会备案。
备案报送路径与载明机关
-/
def check_43e1d2b81e64_50 : Rule :=
  ⟨"常务委员会决定接受辞职后，报", "省人民代表大会", .assembly⟩
theorem rule_43e1d2b81e64_50 (e : Evidence) :
    review check_43e1d2b81e64_50 e = .matched ↔ confirmed check_43e1d2b81e64_50 e :=
  matched_iff check_43e1d2b81e64_50 e
example : tests check_43e1d2b81e64_50 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第九条（节选）　国家出资企业由依法履行出资人职责的省、市、县人民政府确定和公布，并报上一级人民政府国有资产监督管理机构备案。
备案报送路径与载明机关
-/
def check_67cfe99e8bb9_9 : Rule :=
  ⟨"国家出资企业由依法履行出资人职责的省、市、县人民政府确定和公布，并报", "上一级人民政府国有资产监督管理机构", .agency⟩
theorem rule_67cfe99e8bb9_9 (e : Evidence) :
    review check_67cfe99e8bb9_9 e = .matched ↔ confirmed check_67cfe99e8bb9_9 e :=
  matched_iff check_67cfe99e8bb9_9 e
example : tests check_67cfe99e8bb9_9 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第十二条（节选）　县、区人民代表大会代表的具体名额由省人民代表大会常务委员会依照选举法的规定确定，报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_d2e74a1f21c2_12 : Rule :=
  ⟨"县、区人民代表大会代表的具体名额由省人民代表大会常务委员会依照选举法的规定确定，报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_d2e74a1f21c2_12 (e : Evidence) :
    review check_d2e74a1f21c2_12 e = .matched ↔ confirmed check_d2e74a1f21c2_12 e :=
  matched_iff check_d2e74a1f21c2_12 e
example : tests check_d2e74a1f21c2_12 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第三十三条（节选）　自有车辆达到一百辆以上的汽车租赁服务经营者，异地设立分支机构的，报设立地道路运输管理机构备案。
备案报送路径与载明机关
-/
def check_88b55be550a7_33 : Rule :=
  ⟨"自有车辆达到一百辆以上的汽车租赁服务经营者，异地设立分支机构的，报", "设立地道路运输管理机构", .agency⟩
theorem rule_88b55be550a7_33 (e : Evidence) :
    review check_88b55be550a7_33 e = .matched ↔ confirmed check_88b55be550a7_33 e :=
  matched_iff check_88b55be550a7_33 e
example : tests check_88b55be550a7_33 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第三十三条（节选）　村民选举委员会确认选举有效后，当场公布选举结果，向当选的村民委员会成员颁发当选证书，并报乡人民政府备案。
备案报送路径与载明机关
-/
def check_444f7ceef8f3_33 : Rule :=
  ⟨"村民选举委员会确认选举有效后，当场公布选举结果，向当选的村民委员会成员颁发当选证书，并报", "乡人民政府", .government⟩
theorem rule_444f7ceef8f3_33 (e : Evidence) :
    review check_444f7ceef8f3_33 e = .matched ↔ confirmed check_444f7ceef8f3_33 e :=
  matched_iff check_444f7ceef8f3_33 e
example : tests check_444f7ceef8f3_33 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第十四条（节选）　市、县地震工作主管部门应当将新建地震监测设施的建设情况，报省地震工作主管部门备案。
备案报送路径与载明机关
-/
def check_9b485d3d8e26_14 : Rule :=
  ⟨"市、县地震工作主管部门应当将新建地震监测设施的建设情况，报", "省地震工作主管部门", .department⟩
theorem rule_9b485d3d8e26_14 (e : Evidence) :
    review check_9b485d3d8e26_14 e = .matched ↔ confirmed check_9b485d3d8e26_14 e :=
  matched_iff check_9b485d3d8e26_14 e
example : tests check_9b485d3d8e26_14 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第二十二条（节选）　各市人民政府（地区行政公署）可根据本条例制定本地区的风景名胜保护管理实施细则以及有关收费、奖惩办法，并报省人民政府备案。
备案报送路径与载明机关
-/
def check_0fb4fa168b77_22 : Rule :=
  ⟨"各市人民政府（地区行政公署）可根据本条例制定本地区的风景名胜保护管理实施细则以及有关收费、奖惩办法，并报", "省人民政府", .government⟩
theorem rule_0fb4fa168b77_22 (e : Evidence) :
    review check_0fb4fa168b77_22 e = .matched ↔ confirmed check_0fb4fa168b77_22 e :=
  matched_iff check_0fb4fa168b77_22 e
example : tests check_0fb4fa168b77_22 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
